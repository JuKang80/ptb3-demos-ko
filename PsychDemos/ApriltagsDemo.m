function ApriltagsDemo(camId, colordepth, tagSize, tagFamily, targetMarkers)
% 사용법: ApriltagsDemo([camId][, colordepth=1][, tagSize=0.017][, tagFamily='tag16h5'][, targetMarkers])
%
% ApriltagsDemo를 사용해 April tag 마커를 추적하고 라이브 비디오 영상에 시각화합니다.
%
% 비디오 데이터를 캡처하고 PsychCV에 내장된 apriltag 마커 추적 기능으로
% 이러한 fiducial 마커의 강체 위치(rigid position)와 방향(orientation)을
% 검출·추적한 뒤, OpenGL을 통해 마커의 라이브 비디오 위에 대응하는 3D 객체를
% 시각화하는 최소한의 데모입니다.
%
% 이 데모는 출발점으로만 쓸 수 있다는 점에 유의하십시오. 특정 사용 사례에 맞게
% 설정해야 할 매개변수가 너무 많아 함수 매개변수로 모두 전달할 수 없습니다.
% 코드를 읽고 고민한 뒤 필요에 맞게 수정하십시오.
%
% 선택적 매개변수:
%
% camId = 사용할 카메라의 id, []는 기본 카메라를 선택합니다.
% colordepth = 비디오 캡처 모드: 1 = Mono/Gray, 3 = RGB 컬러, 4 = RGBA 컬러.
% tagSize = April tag의 크기(모서리 길이)이며 단위는 미터입니다. 3D 자세 추정에 필요합니다.
% tagFamily = 사용할 April tag family.
% targetMarkers = 추적하고 반환할 마커 id 목록. 기본값은 []로 "모든 마커"를 뜻합니다.
%
%
% 아무 키나 누르면 데모가 종료됩니다.
%

% History:
% 15.03.2024  mk  Derived from ARToolkitDemo.

% 기본값과 정규화된 색상 범위를 설정합니다:
PsychDefaultSetup(2);

if ~IsLinux
    fprintf('Sorry, this demo is currently only supported on Linux.\n');
    return;
end

if nargin < 1 || isempty(camId)
    % 기본 카메라를 사용합니다. 단, 컴퓨터 이름이 "touchy"이면 카메라 2번을 사용합니다:
    camId = [];
    computer = Screen('Computer');
    if strcmp(computer.machineName, 'touchy')
        camId = 2;
    end
end

% 최고 효율을 위해 기본적으로 1채널 모노/그레이스케일 비디오를 사용합니다:
if nargin < 2 || isempty(colordepth)
    colordepth = 1;
end

if nargin < 3 || isempty(tagSize)
    tagSize = 0.017; % April tag 크기(미터). 기본값은 1.7 cm.
end

% 기본 tagFamily가 필요합니다:
if nargin < 4 || isempty(tagFamily)
    tagFamily = 'tag16h5';
end

% 기본적으로 모든 마커를 검출합니다:
if nargin < 5 || isempty(targetMarkers)
    targetMarkers = [];
end

try
    % 이 간단한 데모에서는 싱크 테스트를 하지 않습니다:
    olsync = Screen('Preference', 'SkipSyncTests', 2);

    % 렌더링을 위해 OpenGL을 설정합니다:
    InitializeMatlabOpenGL;

    % 표시용 온스크린 창을 엽니다:
    screenid = max(Screen('Screens'));

    PsychImaging('PrepareConfiguration');
    % 거울처럼 보이는 화면 때문에 시청자가 혼란스럽지 않도록 이미지를 수평으로 뒤집습니다:
    % PsychImaging('AddTask', 'AllViews', 'FlipHorizontal');
    [win, winrect] = PsychImaging('OpenWindow', screenid, 0);

    % 비디오 캡처 장치 camId를 기본 해상도로 열고, 1채널 그레이스케일 이미지를 반환합니다:
    grabber = Screen('OpenVideoCapture', win, camId, [], colordepth);

    % 가능한 최대 프레임레이트로 비디오 캡처를 시작합니다:
    Screen('StartVideoCapture', grabber, realmax, 1);

    % 이미지 형식을 조회할 수 있는 텍스처 하나를 가져옵니다:
    vidtex = Screen('GetCapturedImage', win, grabber);
    [w, h] = Screen('WindowSize', vidtex)
    channels = Screen('PixelSize', vidtex) / 8

    % 모든 콘텐츠를 창에 꽉 차게 확대하기 위한 배율을 계산합니다:
    [winw, winh] = Screen('WindowSize', win);
    winscale = [winw / w, winh / h];

    % 추적기의 디버그 레벨:
    PsychCV('Verbosity', 3);

    % Apriltags를 초기화합니다:

    % 카메라 내부 파라미터(intrinsics). 보정(calibration)에서 얻어야 하지만 여기서는 임의로 정합니다:
    cx = w / 2;
    cy = h / 2;
    fx = w * 0.555;
    fy = w * 0.555;
    camIntrinsics = [ cx, cy, fx, fy ];

    % 3D 렌더링을 위한 시야 절두체(view frustum)의 근거리·원거리 거리, 0.01 - 5 미터:
    zmin = 0.01;
    zmax = 5;

    % 3D 마커의 6-DoF 자세 재구성용 매개변수를 설정하고, 비디오 위에 겹쳐 그릴 태그
    % 렌더링에 사용할 GL_PROJECTION_MATRIX를 가져옵니다:
    projectionMatrix = PsychCV('April3DSettings', camIntrinsics, tagSize, zmin, zmax);

    % April tag family, 입력 이미지 크기, 원본 비디오 입력 이미지의 속성을 지정하고,
    % Psychtoolbox 비디오 캡처 엔진이 마커 검출용 입력으로 카메라 이미지를 저장할
    % imgbuffer 메모리 버퍼 핸들을 가져옵니다:
    imgbuffer = PsychCV('AprilInitialize', tagFamily, w, h, channels);

    % 기본값인 1개 스레드 대신 8개 스레드로 멀티스레드 동작을 요청합니다:
    PsychCV('AprilSettings', 8);

    % 2D 태그 마커 검출용 조정 가능한 매개변수:
    % [nrThreads, imageDecimation, quadSigma, refineEdges, decodeSharpening] = PsychCV('AprilSettings', 1, 2, 0.5, 1, 1)

    % 시각화할 마커 몇 개:
    marker = [9, 11, 23];

    % 렌더링할 객체의 크기(미터):
    sizeM = 0.01;

    % 간단한 테스트용 OpenGL 3D 렌더링을 설정합니다:
    Screen('BeginOpenGL', win);

    % 투영 행렬을 apriltags가 제공한 값으로 설정합니다:
    glMatrixMode(GL.PROJECTION);
    glLoadMatrixd(projectionMatrix);

    % modelview 행렬을 단위 행렬로 초기화합니다. 각 객체를 그릴 때마다 apriltag의
    % modelview 행렬로 덮어쓰게 됩니다:
    glMatrixMode(GL.MODELVIEW);
    glLoadIdentity;

    % 광원 위치를 지정합니다:
    glEnable(GL.LIGHTING);
    glEnable(GL.LIGHT0);
    glLightfv(GL.LIGHT0, GL.POSITION, [ 0, 0, 1, 0 ]);

    % 다음 객체의 색상(정확히는 재질의 빛 반사 특성)을 초록빛으로 바꿉니다.
    % ambient와 diffuse 반사 특성만 변경하며, specular 반사 색상은 기본값인
    % "흰색"으로 둡니다:
    glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.0 0.6 0.0 1 ]);
    glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 0.0 0.6 0.0 1 ]);

    % 올바른 뷰포트를 설정합니다:
    glViewport(0, 0, w * winscale(1), h * winscale(2));

    % 배경 지우개 색(clearcolor)을 정의합니다:
    glClearColor(0,0,0,0);

    % 깊이 보정된 3D 렌더링을 위해 깊이 테스트를 활성화합니다:
    glEnable(GL.DEPTH_TEST);

    % OpenGL 3D 설정이 끝났습니다:
    Screen('EndOpenGL', win);

    % 통계를 초기화합니다:
    count = 0;
    tstart = GetSecs;
    KbReleaseWait;

    % 키를 누를 때까지 추적 및 시각화 루프를 실행합니다:
    while ~KbCheck
        % vidtex로 다음 캡처 이미지를 가져옵니다. 'specialMode'= 4 플래그는
        % 비디오 데이터를 'imgbuffer'가 가리키는 PsychCV() 메모리 버퍼에 넣도록
        % 요청합니다:
        vidtex = Screen('GetCapturedImage', win, grabber, 1, vidtex, 4, imgbuffer);

        % 캡처한 비디오 이미지를 배경으로 그립니다:
        Screen('DrawTexture', win, vidtex, [], ScaleRect(Screen('Rect', vidtex), winscale(1), winscale(2)));

        % 이 프레임의 3D 객체를 렌더링하기 전에 깊이 버퍼를 지웁니다:
        Screen('BeginOpenGL', win);
        glClear(GL.DEPTH_BUFFER_BIT);
        Screen('EndOpenGL', win);

        %fprintf('\n=================================\n');

        % 캡처한 이미지에서 apriltags를 검출합니다:
        detectedMarkers = PsychCV('AprilDetectMarkers', targetMarkers);

        % 각 후보 마커에 대해...
        j = 0;
        for i = 1:length(detectedMarkers)
            % i번째 후보가 신뢰할 수 있게 검출되었나요?
            score = detectedMarkers(i).MatchQuality;
            hamming = detectedMarkers(i).HammingErrorBits;

            if score > 100 && hamming <= 2
                % 예. 마커 정보를 가져옵니다:
                j = j + 1;
                id = detectedMarkers(i).Id;

                % 마커 중심의 (x,y) 2D 이미지 위치를 초록색 점으로 시각화합니다:
                xy = detectedMarkers(i).Center2D;
                Screen('DrawDots', win, xy .* winscale', 10, [0 1 0], [], 1);

                % 마커 모서리의 (x,y) 2D 이미지 위치를 노란색 점으로, 경계를 빨간색
                % 선으로 시각화합니다:
                xyv = detectedMarkers(i).Corners2D;
                Screen('FramePoly', win, [1 0 0], xyv' .* winscale, 2);
                Screen('DrawDots', win, xyv .* winscale', 10, [1 1 0], [], 1);

                % 3D 자세와 자세 재구성 오류:
                poseError = detectedMarkers(i).PoseError;

                % OpenGL GL_MODELVIEW_MATRIX와 호환되는 4x4 행렬로 표현한 자세:
                OpenGLPoseMatrix = detectedMarkers(i).ModelViewMatrix;

                % apriltag 고유의 기준 좌표계에서 마커 중심의 3D 위치.
                % 자세 행렬에서 3성분 평행이동 벡터로 mpos를 추출합니다:
                mpos = detectedMarkers(i).TransformMatrix(1:3, 4);
                %fprintf('Id: %i  Hamming %i  Score %f  PosError [mm]: %f\n', id, hamming, score, poseError * 1e3);

                % 각 마커 중심 옆에 마커 id와 추정된 'mpos' 3D 중심 좌표(미터,
                % 카메라 광학 중심 기준, x축은 오른쪽, y축은 아래, z축은 카메라
                % 반대편 즉 광축을 따라 보는 방향)를 텍스트로 그립니다:
                statusTxt = sprintf('%i: %04f : %04f : %04f', id, mpos(1), mpos(2), mpos(3));
                Screen('DrawText', win, statusTxt, xy(1) * winscale(1) + 10, xy(2) * winscale(2), [1 0 1], [], 0);

                % 검출된 마커를 OpenGL 3D 렌더링으로 3D에서도 시각화합니다:
                Screen('BeginOpenGL', win);

                % OpenGLPoseMatrix로 마커의 강체 위치와 방향을 설정합니다:
                glLoadMatrixd(OpenGLPoseMatrix);

                % 태그 위에 기준 좌표계를 그려 태그의 위치와 방향을 시각화합니다:
                % 태그는 x-y 평면에 있고 z축은 표면 법선 벡터처럼 태그 밖으로 나옵니다.
                % 3D로 작은 기준 좌표계를 그립니다. 즉 x/y/z축을 빨강, 초록, 파랑 선으로 그립니다:
                glDisable(GL.LIGHTING);

                glBegin(GL.LINES);
                glColor3d(1, 0, 0);
                glVertex3d(0, 0, 0);
                glVertex3d(sizeM, 0, 0);

                glColor3d(0, 1, 0);
                glVertex3d(0, 0, 0);
                glVertex3d(0, sizeM, 0);

                glColor3d(0, 0, 1);
                glVertex3d(0, 0, 0);
                glVertex3d(0, 0, sizeM);
                glEnd;

                % 재미로, 벡터 'marker'로 지정된 태그에 "붙은" 3D 객체도 그립니다:
                glEnable(GL.LIGHTING);

                % markerId에 따라 그리는 3D 객체를 바꿉니다:
                glTranslatef(0, 0, sizeM/2)
                switch j
                    case 1,
                        glutSolidTeapot(sizeM);
                    case 2,
                        glutSolidCube(sizeM);
                    case 3,
                        glutSolidSphere(sizeM, 50, 50);
                end

                % 이 마커의 3D 그리기가 끝났습니다:
                Screen('EndOpenGL', win);
            end
        end

        % 갱신된 이미지를 다음 retrace에 표시합니다:
        Screen('Flip', win);

        % 다음 추적 루프 반복...
        count = count + 1;
    end

    % 통계...
    telapsed = GetSecs - tstart;
    fprintf('Average fps: %f\n', count / telapsed);

    % 캡처를 중지하고 엔진과 온스크린 창을 닫습니다:
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    sca;

    % 추적기를 종료합니다:
    PsychCV('AprilShutdown');
catch
   sca;
   PsychCV('AprilShutdown');
end

% 싱크 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', olsync);
