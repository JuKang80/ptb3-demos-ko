function Kinect3DDemo(stereomode)
% Kinect3DDemo - Kinect 장치에서 비디오와 깊이(depth) 데이터를 캡처해 표시합니다.
%
% 사용법:
%
% Kinect3DDemo([stereomode=0])
%
% USB 버스에 연결된 Microsoft Kinect 장치에 접속한 뒤, Kinect가 보내는
% 비디오와 깊이 데이터를 캡처해 표시합니다.
%
% 초기 시제품(프로토타입)입니다.
%
% 조작 키와 기능:
%
% 'a' == 물체를 보는 사람에게서 멀어지게 이동해 축소(zoom out)합니다.
% 'z' == 물체를 보는 사람에게 가깝게 이동해 확대(zoom in)합니다.
% 좌우 방향키 == 물체를 수직축 기준으로 회전합니다.
% 상하 방향키 == 물체를 수평축 기준으로 회전합니다.
% SPACE = 실시간 3D 피드를 켜고 끕니다.
% 'm' = 메시(mesh) 표시와 포인트 클라우드(point-cloud) 표시를 전환합니다.
% ESCAPE == 데모를 종료합니다.
%
% 옵션:
%
% stereomode = n. n > 0이면 입체(stereoscopic) 렌더링을 활성화합니다.
% 도형을 약간 다른 두 시점에서 렌더링하고, Psychtoolbox에 내장된 입체 표시
% 알고리즘 중 하나로 3D 자극을 제시합니다. 아직 매우 초기 단계라 잘
% 동작하지는 않습니다.
%
% 더 자세한 내용은 help PsychKinect, help PsychKinectCore, help InstallKinect를
% 참고하세요.
%

% History:
% 5.12.2010  mk  Written.

global win;

% 스크립트가 OpenGL Psychtoolbox 환경에서 실행 중인지 확인합니다.
AssertOpenGL;

%PsychDebugWindowConfiguration;
dst1 = [0, 0, 640, 480];
dst2 = [650, 0, 650+640, 480];

if nargin < 1 || isempty(stereomode)
    stereomode = 0;
end;

% 응답 키: 키코드를 키 이름에 매핑합니다.
KbName('UnifyKeyNames');
closer = KbName('a');
farther = KbName('z');
quitkey = KbName('ESCAPE');
rotateleft = KbName('LeftArrow');
rotateright = KbName('RightArrow');
rotateup = KbName('UpArrow');
rotatedown = KbName('DownArrow');
toggleCapture = KbName('space');
toggleMesh = KbName('m');

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% 이 간단한 데모에서는 Synctests를 비활성화합니다:
Screen('Preference','SkipSyncTests',1);

% OpenGL 3D 렌더링을 지원하도록 Psychtoolbox를 설정하고 MATLAB용 mogl
% OpenGL 래퍼를 초기화합니다. OpenGL 함수를 처음 호출하기 전에 반드시
% 이 작업을 해야 합니다:
%InitializeMatlabOpenGL(0,1);
InitializeMatlabOpenGL(0,0);

% 더블 버퍼링된 전체 화면 창을 엽니다. stereomode를 제외한 모든 설정은
% 기본값을 사용합니다:
rect = [];
%rect = [0 0 1300 500];

if stereomode > 0
    PsychImaging('PrepareConfiguration');
    [win , winRect] = PsychImaging('OpenWindow', screenid, 0, rect, [], [], stereomode);
else
    [win , winRect] = Screen('OpenWindow', screenid, 0, rect, [], [], stereomode);
end

if stereomode > 5 && stereomode < 10
    SetAnaglyphStereoParameters('OptimizedColorAnaglyphMode', win);
end

% OpenGL 래퍼가 사용할 수 있도록 온스크린 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 온스크린 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 종횡비를 구합니다. 3D 물체를 왜곡 없이 표시하려면 정사각형이
% 아닌 픽셀을 보정해야 합니다:
ar=winRect(4)/winRect(3);

% 깊이 테스트(depth test)로 가림(occlusion) 처리가 제대로 되도록
% 활성화합니다:
glEnable(GL.DEPTH_TEST);

% 투영 행렬(projection matrix)을 설정합니다. 이는 핀홀 카메라 모델에
% 해당하는 원근 투영을 정의하며, 사람의 눈과 일반 실제 카메라를 잘
% 근사합니다. 뭐, 3줄의 코드로 할 수 있는 최선의 근사치죠 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

% 시야각(field of view)은 시선에서 +/- 20도입니다. 0.1 거리 단위보다
% 가깝거나 200 거리 단위보다 멀리 있는 물체는 잘려 나가며, 종횡비는 모니터
% 종횡비에 맞춰집니다:
gluPerspective(20.0,1/ar,0.1,10000.0);

% 모델뷰 행렬(modelview matrix)을 설정합니다. 가상 카메라의 위치, 방향,
% 시선 방향을 정의합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 기준 점(dot)을 그릴 때 사용할 점 크기를 설정합니다
glPointSize(3.0);

% 물체의 초기 z-거리를 설정합니다:
zz = 50.0;
ang = 0.0;      % 초기 회전 각도
tilt = 0.0;

% 간단히 입체 렌더링을 하기 위한 길이 단위 기준 눈 간격의 절반입니다.
% 이 입체 방식은 올바르지 않지만 그럭저럭 괜찮은 데모가 됩니다. 알맞은
% 값을 찾는 일은 그리 어렵지 않지만 독자의 연습 문제로 남겨 둡니다.
eye_halfdist=3;
if stereomode == 0
    eye_halfdist=0;
end

% OpenGL 설정을 마치고 OpenGL 오류가 있는지 확인합니다:
Screen('EndOpenGL', win);

% 모니터의 한 flip 간격 길이를 가져옵니다. 부드러운 애니메이션에
% 필요합니다.
ifi = Screen('GetFlipInterval', win);

kinect = PsychKinect('Open');

%PsychKinect('ApplyCalibrationFile', kinect, '/home/kleinerm/Downloads/kinect_calibration.yml');

% Kinect 모터를 테스트하려면 이 부분을 활성화하세요:
if 0
    PsychKinect('SetAngle', kinect, -30);
    WaitSecs('YieldSecs', 0.5);
    for angle = -30:30
        PsychKinect('SetAngle', kinect, angle);
        WaitSecs('YieldSecs', 0.50);
    end

    % Kinect를 수평의 직립 위치로 되돌립니다:
    PsychKinect('SetAngle', kinect, 0);
end

% Kinect 캡처를 시작합니다:
PsychKinect('Start', kinect);

% 먼저 VBL에 동기화합니다:
vbl=Screen('Flip', win);

% 몇 가지 통계용 변수...
tstart=vbl;
framecount = 0;
waitframes = 1;

doMesh = 0;
doCapture = 1;
oldKeyIsDown = KbCheck;
tex1 = [];
tex2 = [];
mymesh = [];

% 애니메이션 루프: 키를 누르거나 1분이 지날 때까지 실행합니다...
t = GetSecs;
while ((GetSecs - t) < 600)
    if doCapture
        % 이전 메시가 있으면 해제합니다:
        if 1 && ~isempty(mymesh)
            PsychKinect('DeleteObject', win, mymesh);
            mymesh = [];
        end

        % 장치에서 새 프레임을 가져오려고 시도합니다. 사용 가능한 프레임이
        % 없으면 블록(대기)합니다:
        [rc, cts] = PsychKinect('GrabFrame', kinect, 1);
        if rc > 0
            % 활성화된 경우 RGB 카메라의 비디오 영상을 출력합니다:
            if 0
                [imbuff, width, height, channels] = PsychKinect('GetImage', kinect, 1, 1);
                if width > 0 && height > 0
                    tex2 = Screen('SetOpenGLTextureFromMemPointer', win, tex2, imbuff, width, height, channels, 1, GL.TEXTURE_RECTANGLE_EXT);
                end
            else
                if ~isempty(tex2)
                    Screen('Close', tex2);
                end
                tex2 = [];
            end

            % Kinect가 본 장면을 3D로 인코딩한 메시 객체를 만듭니다:
            mymesh = PsychKinect('CreateObject', win, kinect);

            % 이 Kinect 프레임의 데이터를 다 가져왔으므로 해제합니다.
            PsychKinect('ReleaseFrame', kinect);

            % 유효한 메시가 없나요? 위로 가서 다시 시도합니다.
            if isempty(mymesh)
                continue;
            end
        else
            % Kinect에서 유효한 데이터가 없나요? 위로 가서 다시 시도합니다.
            continue;
        end
    end

    % 활성화된 경우 Kinect 컬러 영상을 그립니다:
    if 0 && ~isempty(mymesh.tex) && (mymesh.tex > 0)
        Screen('DrawTexture', win, mymesh.tex, [], dst1);
    end

    % 활성화된 경우 Kinect 깊이 영상을 그립니다:
    if ~isempty(tex2) && (tex2 > 0)
        Screen('DrawTexture', win, tex2, [], dst2);
    end

    % 다음 프레임을 그리기 위해 OpenGL 렌더링으로 전환합니다:
    Screen('BeginOpenGL', win);

    % 왼쪽 눈 카메라는 3D 위치 (-eye_halfdist,0,zz)에 있고, 위쪽 방향
    % (0,1,0)을 향하며, 세계 좌표계의 원점 (0,0,0)을 바라봅니다:
    glLoadIdentity;
    gluLookAt(-eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);

    % 왼쪽 눈용 이미지 버퍼에 그립니다:
    Screen('EndOpenGL', win);
    Screen('SelectStereoDrawBuffer', win, 0);
    Screen('BeginOpenGL', win);

    % 가림 처리가 제대로 되도록 깊이 버퍼를 지웁니다:
    glClear(GL.DEPTH_BUFFER_BIT);

    % 실제로 도형을 그리는 하위 함수를 호출합니다(아래 참고):
    drawShape(mymesh, doMesh, ang, tilt);

    % 입체 렌더링이 요청되었나요?
    if (stereomode > 0)
        % 네! 같은 물체를 카메라 위치만 바꿔 오른쪽 눈용으로 한 번 더
        % 렌더링해야 합니다:

        % 오른쪽 눈 카메라는 3D 위치 (+eye_halfdist,0,zz)에 있고, 위쪽 방향
        % (0,1,0)을 향하며, 세계 좌표계의 원점 (0,0,0)을 바라봅니다:
        glLoadIdentity;
        gluLookAt(+eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);
        % 오른쪽 눈용 이미지 버퍼에 그립니다:
        Screen('EndOpenGL', win);
        Screen('SelectStereoDrawBuffer', win, 1);
        Screen('BeginOpenGL', win);

        % 가림 처리가 제대로 되도록 깊이 버퍼를 지웁니다:
        glClear(GL.DEPTH_BUFFER_BIT);

        % 실제로 도형을 그리는 하위 함수를 호출합니다(아래 참고):
        drawShape(mymesh, doMesh, ang, tilt);
    end;

    % Psychtoolbox 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를
    % 확인합니다.
    Screen('EndOpenGL', win);

    % 이 자극의 그리기가 끝났다고 Psychtoolbox에 알려 주어 그리기를
    % 최적화할 수 있게 합니다:
    Screen('DrawingFinished', win);

    % 이제 모든 그리기 명령이 제출되었으므로 Flip 전에 다른 작업을 처리할
    % 수 있습니다:

    % 키보드 입력이 있었는지 확인합니다:
    [KeyIsDown, endrt, KeyCode] = KbCheck(-1);
    if KeyIsDown
        if ( KeyIsDown==1 && KeyCode(closer)==1 )
            zz=zz-0.25;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(farther)==1 )
            zz=zz+0.25;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotateright)==1 )
            ang=ang+1.0;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotateleft)==1 )
            ang=ang-1.0;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotatedown)==1 )
            tilt=tilt+1.0;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotateup)==1 )
            tilt=tilt-1.0;
            KeyIsDown=0;
        end
    end

    if KeyIsDown && ~oldKeyIsDown
        oldKeyIsDown = KeyIsDown;

        if ( KeyIsDown==1 && KeyCode(toggleCapture)==1 )
            doCapture = ~doCapture;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(toggleMesh)==1 )
            doMesh = ~doMesh;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(quitkey)==1 )
            break;
        end
    else
        oldKeyIsDown = KeyIsDown;
    end

    % 프레임 애니메이션 카운터를 갱신합니다:
    framecount = framecount + 1;

    % 이 프레임 작업을 마칩니다:

    % 마지막으로 디스플레이가 갱신된 뒤 'waitframes'번의 주사가 지난
    % 시점에, 수직 귀선(vertical retrace)에 동기화해 렌더링된 영상을
    % 표시합니다:
    vbl = Screen('Flip', win, vbl + (waitframes - 0.5) * ifi);
    %Screen('Flip', win, 0, 0, 2);
end

% 디스플레이 루프 종료: 종료 작업을 수행합니다...
vbl = Screen('Flip', win);

% 평균 프레임레이트를 계산해 표시합니다:
fps = framecount / (vbl - tstart) %#ok<NOPRT,NASGU>

% 마지막 메시를 삭제합니다:
if ~isempty(mymesh)
    PsychKinect('DeleteObject', win, mymesh);
    mymesh = [];
end

% Kinect 캡처 작업을 멈춥니다:
PsychKinect('Stop', kinect);

% 장치를 닫고 대기(standby) 모드로 해제합니다:
PsychKinect('Close', kinect);

% 상위 수준 드라이버를 종료합니다:
PsychKinect('Shutdown');

% 온스크린 창을 닫고 나머지 리소스를 모두 해제합니다:
sca;

% 이 간단한 데모가 끝났으니 Synctests를 다시 활성화합니다:
Screen('Preference','SkipSyncTests',1);

% 잘 끝났습니다!
return

% drawShape가 실제 그리기를 수행합니다:
function drawShape(mymesh, doMesh, ang, tilt)
% OpenGL 명령을 실행하는 각 하위 함수에서는 GL을 "global"로 선언해야
% 합니다:
global GL
global win

% 모델뷰 행렬을 백업합니다:
glPushMatrix;

% 축을 중심으로 한 회전을 설정합니다:
glTranslatef(0,0,-10);
glRotated(ang,0,1,0);
glRotated(tilt,1,0,0);

% 보기 좋도록 몇 가지 다른 회전/이동을 추가합니다:
glTranslatef(0,0,+10);
glRotated(180,0,1,0);
glRotated(180,0,0,1);

% 물체를 a 배율로 확대/축소합니다:
a=10;
glScalef(a,a,a);

% 렌더링합니다!
PsychKinect('RenderObject', win, mymesh, doMesh);

% 모델뷰 행렬을 복원합니다:
glPopMatrix;

% 끝났으므로 메인으로 돌아갑니다:
return;
