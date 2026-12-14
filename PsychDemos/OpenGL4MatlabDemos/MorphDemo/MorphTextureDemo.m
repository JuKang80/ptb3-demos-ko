function MorphTextureDemo(dotson, normalson, stereomode, usefastoffscreenwindows)
% function MorphTextureDemo([dotson][, normalson][,stereomode][, usefastoffscreenwindows])
%
% MorphTextureDemo -- "moglmorpher"를 사용해 3D 도형과 Texture를 빠르게
% 모핑(morphing)하고 렌더링하는 방법을 보여 주는 데모입니다. moglmorpher의
% 목적과 기능은 "help moglmorpher"에서 확인할 수 있습니다.
%
% 이 데모는 OBJ 파일에서 모핑 가능한 도형 두 개와 Texture 두 개를 불러온 뒤,
% 간단한 사인(sine) 함수로 모핑의 시간 변화를 정의해 두 도형을 계속 서로
% 모핑시킵니다.
%
% 제어 키와 기능: 'a' == 물체를 시점에서 멀리 옮겨 축소(zoom out).
% 'z' == 물체를 시점에 가깝게 옮겨 확대(zoom in). 'k', 'l'
% == 축을 중심으로 물체 회전. 'ESC' == 데모 종료.
%
% 옵션:
%
% dotson = 0(기본값)이면 표면만 표시합니다. 1이면 밑에 깔린 메시(mesh)의
% 꼭짓점(vertex)을 시각화하기 위한 점을 몇 개 그립니다. 2이면 메시 자체를
% 도형 위에 겹쳐 표시합니다. 3 또는 4이면 투영된 꼭짓점의 2D 좌표도 표준
% Matlab figure 창에 시각화합니다.
%
% normalson = 1이면 표면 법선 벡터(surface normal vector)를 표면 위에 작은
% 초록색 선으로 시각화합니다.
%
% stereomode = n. n>0이면 입체(stereoscopic) 렌더링을 활성화합니다. 도형을
% 약간 다른 두 시점에서 렌더링하고, Psychtoolbox에 내장된 입체 디스플레이
% 알고리즘 중 하나로 3D 자극을 제시합니다. 아직 매우 실험적인 기능이라
% 잘 동작하지는 않습니다.
%
% usefastoffscreenwindows = 0(기본값)이면 아무 그래픽 카드에서나 동작합니다.
% 최신 하드웨어가 있다면 1로 설정하세요. 빠른 offscreen window를 지원하며,
% 도형 모핑을 훨씬 빠르게 구현할 수 있습니다.
%
% 이 데모와 모핑 가능한 OBJ 도형은 독일 Tuebingen의 MPI for Biological
% Cybernetics 소속 Dr. Quoc C. Vuong이 기여했습니다.

morphnormals = 1;
global win;

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다.
AssertOpenGL;

% OpenGL shading language(GLSL)을 이용한 픽셀 단위 조명(per-pixel lighting)을
% 사용할까요? 아직 잘 동작하지 않습니다.
perpixellighting = 0;

% 렌더링 플래그의 기본 설정입니다.
if nargin < 1 || isempty(dotson)
    dotson = 0;     % 참조 점 표시: 끄기(0), 켜기(1), 참조 선 표시(2)
end
dotson %#ok<NOPRT>

if nargin < 2 || isempty(normalson)
    normalson = 0;     % 참조 점 표시: 끄기(0), 켜기(1), 참조 선 표시(2)
end
normalson %#ok<NOPRT>

if nargin < 3 || isempty(stereomode)
    stereomode = 0;
end;
stereomode %#ok<NOPRT>

if nargin < 4 || isempty(usefastoffscreenwindows)
    usefastoffscreenwindows = 0;
end
usefastoffscreenwindows %#ok<NOPRT>

% 반응 키: 키 코드를 키 이름에 연결합니다.
KbName('UnifyKeyNames');
closer = KbName('a');
farther = KbName('z');
quitkey = KbName('ESCAPE');
rotateleft = KbName('l');
rotateright = KbName('k');

% OBJ 파일을 불러옵니다. 이때 토폴로지(topology)와 texcoords, normals 사용
% 방식이 정의됩니다. 여러 물체를 불러올 때는 LoadOBJFile()을 여러 번 호출하면
% 됩니다.
basepath = [fileparts(which(mfilename)) '/'];
objs = [ LoadOBJFile([basepath 'texblob01.obj']) LoadOBJFile([basepath 'texblob02.obj']) ];

% 표시에 사용할 화면을 찾습니다.
screenid=max(Screen('Screens'));

% 이 간단한 데모에서는 Synctests를 비활성화합니다.
oldskip = Screen('Preference','SkipSyncTests', 2);

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고, Matlab용 OpenGL
% 래퍼인 mogl을 초기화합니다. OpenGL 함수를 처음 호출하기 전에 반드시 이
% 작업을 해야 합니다. 디버그 레벨을 0으로 두면 더 빠르지만 오류 검사는 하지
% 않습니다.
InitializeMatlabOpenGL(0,0);

% 더블 버퍼 전체 화면 창을 엽니다. stereomode를 제외한 모든 설정은 기본값을
% 그대로 사용합니다.
if dotson~=3 && dotson~=4
   rect = [];
else
   rect = [0 0 500 500];
end;

if usefastoffscreenwindows
    [win , winRect] = Screen('OpenWindow', screenid, 0, rect, [], [], stereomode, [], kPsychNeedFastOffscreenWindows);
else
    [win , winRect] = Screen('OpenWindow', screenid, 0, rect, [], [], stereomode);
end

% Texture 매핑을 설정합니다.

% Psychtoolbox에서 Texture를 불러오고 생성합니다.
basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];
texname = [basepath 'konijntjes1024x768blur.jpg'];
texture = imread(texname);
texid(1) = Screen('MakeTexture', win, texture);

texname = [basepath 'konijntjes1024x768.jpg'];
texture = imread(texname);
texid(2) = Screen('MakeTexture', win, texture);

% Matlab imread()로 읽은 이미지가 전치(transpose)되어 있으므로
% (u,v) <-> (v,u)를 바꿔 줍니다.
texcoords(2,:) = objs{1}.texcoords(1,:);
texcoords(1,:) = 1 - objs{1}.texcoords(2,:);

gltextarget = GL.TEXTURE_RECTANGLE_EXT;

% 사각형(rectangle) Texture: texcoords는 2의 거듭제곱 크기 Texture가 아니라
% 사각형 Texture에 맞게 만들어졌으므로 다시 스케일을 조정해야 합니다.
texcoords(1,:) = texcoords(1,:) * size(texture,1);
texcoords(2,:) = texcoords(2,:) * size(texture,2);

% moglmorpher를 초기화합니다.
moglmorpher('reset');

% 모핑 도형으로 사용할 OBJS를 moglmorpher에 추가합니다.
for i=1:size(objs,2)
    objs{i}.texcoords = texcoords; % 수정한 Texture 좌표를 넣습니다.
    meshid(i) = moglmorpher('addMesh', objs{i}); %#ok<AGROW,NASGU>
end

% 모핑 도형의 개수를 출력합니다.
count = moglmorpher('getMeshCount') %#ok<NOPRT,NASGU>

% OpenGL 래퍼가 사용할 수 있도록 온스크린 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 온스크린 창 'win'에
% 그려집니다.
Screen('BeginOpenGL', win);

if perpixellighting==1
    % 픽셀 단위 조명용 GLSL 셰이더를 불러와 GLSL 프로그램을 만듭니다...
    shaderpath = [PsychtoolboxRoot '/PsychDemos/OpenGL4MatlabDemos/GLSLDemoShaders/'];
    glsl=LoadGLSLProgramFromFiles([shaderpath 'Pointlightshader'],1);
    % ...그리고 셰이더 프로그램을 활성화합니다.
    glUseProgram(glsl);
end;

% 모핑된 Texture용 Texture 매핑을 설정합니다.
glEnable(gltextarget);

% Texture 적용 함수를 고릅니다. 물체 표면의 빛 반사 특성을 변조(modulate)해야
% 합니다.
glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);

% 화면의 가로세로비(aspect ratio)를 구합니다. 3D 물체를 왜곡 없이 표시하려면
% 정사각형이 아닌 픽셀을 보정해야 합니다.
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은 Gouraud
% 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL.LIGHTING);

% 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL 구현은 최소 8개의
% 광원을 지원합니다.
glEnable(GL.LIGHT0);

% 깊이 검사(depth test)로 올바른 가림(occlusion) 처리를 활성화합니다.
glEnable(GL.DEPTH_TEST);

% 주변광(ambient), 확산광(diffuse), 정면 반사광(specular)의 반사 계수를
% 설정해 빛 반사 특성을 정의합니다.
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.5 0.5 0.5 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ .7 .7 .7 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SPECULAR, [ 0.2 0.2 0.2 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SHININESS,12);

% 모핑 과정에서 표면 법선이 어떻게 변하든 항상 단위 길이로 정규화되도록
% 합니다. 정확한 조명 계산에 꼭 필요합니다.
glEnable(GL.NORMALIZE);

% 투영 행렬을 설정합니다. 핀홀(pin-hole) 카메라 모델에 해당하는 원근 투영을
% 정의하며, 이는 사람의 눈과 일반 실제 카메라를 근사하는 좋은 방법입니다.
% 뭐, 3줄의 코드로 할 수 있는 최선의 근사치죠 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

% 시선에서 좌우 +/- 25도의 시야각을 사용합니다. 거리 단위로 0.1보다 가깝거나
% 200보다 먼 물체는 잘려나가며, 가로세로비는 모니터에 맞게 조정됩니다.
gluPerspective(25.0,1/ar,0.1,200.0);

% modelview 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
% 정의합니다.
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 월드 원점을 기준으로 광원의 위치를 설정합니다.
% (20 , 20, 20)에 점 광원(point light source)을 둡니다...
glLightfv(GL.LIGHT0,GL.POSITION,[ 20 20 20 0 ]);

% 광원의 방출(emission) 특성을 설정합니다.

% 흰색 (1,1,1,1) 확산광을 방출합니다.
glLightfv(GL.LIGHT0,GL.DIFFUSE, [ 1 1 1 1 ]);

% 흰색 (1,1,1,1) 정면 반사광을 방출합니다.
glLightfv(GL.LIGHT0,GL.SPECULAR, [ 1 1 1 1 ]);

% 약한 주변광도 조금 있습니다.
glLightfv(GL.LIGHT0,GL.AMBIENT, [ 0.1 0.1 0.1 1 ]);

% 참조 점을 그릴 때 사용할 점 크기를 설정합니다.
glPointSize(3.0);
glColor3f(0,0,1);

% 참조 선의 두께를 설정합니다.
glLineWidth(2.0);

% 참조 선이 표면에 가려지지 않도록 z-오프셋을 추가합니다.
glPolygonOffset(0, -5);
glEnable(GL.POLYGON_OFFSET_LINE);

% 천천히 회전하며 모핑되는 물체의 회전량과 회전 방향을 초기화합니다.
theta=0;
rotatev=[ 0 0 1 ];

% 모핑 벡터를 초기화합니다.
w = [ 0 1 ];


% 물체의 초기 z-거리를 설정합니다.
zz = 20.0;

ang = 0.0;      % 초기 회전 각도

% 간단하고 빠르게 입체 렌더링을 하기 위한 눈 간격의 절반(길이 단위)입니다.
% 이 방식의 입체 렌더링은 정확하지 않지만 데모로는 보기 좋습니다. 적절한
% 값을 찾는 것은 그리 어렵지 않으며, 독자의 연습 문제로 남겨 둡니다.
eye_halfdist=3;

% OpenGL 설정을 마치고 OpenGL 오류가 있는지 확인합니다.
Screen('EndOpenGL', win);

% 초기 가중치를 바탕으로 다음 프레임에 사용할 모핑 도형을 계산합니다.
moglmorpher('computeMorph', w, morphnormals);

% 초기 모핑 Texture를 계산하고, 결과를 MOGL에서 사용할 수 있도록
% Psychtoolbox에서 표준 OpenGL Texture 핸들과 target을 받습니다.
[morphtexid, gltexid, gltextarget] = moglmorpher('morphTexture', win, w, texid);

% 부드러운 애니메이션에 필요한 모니터 한 번의 flip 간격을 가져옵니다.
ifi = Screen('GetFlipInterval', win);

% 처음에는 VBL에 동기화합니다.
vbl=Screen('Flip', win);

% 몇 가지 통계용 변수입니다...
tstart=vbl;
framecount = 0;
waitframes = 1;

% 애니메이션 루프: 키를 누르거나 1분이 지날 때까지 실행합니다...
t = GetSecs;
while ((GetSecs - t) < 60)
    % 다음 프레임을 그리기 위해 OpenGL 렌더링으로 전환합니다.
    Screen('BeginOpenGL', win);

    % 렌더링에 사용할 모핑 Texture를 바인딩합니다.
    glBindTexture(gltextarget, gltexid);
    
    % 왼쪽 눈 카메라는 3D 위치 (-eye_halfdist,0,zz)에 있고, 위쪽은 (0,1,0)
    % 방향이며, 월드 좌표계의 원점 (0,0,0)을 바라봅니다.
    glLoadIdentity;
    gluLookAt(-eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);

    % 왼쪽 눈용 이미지 버퍼에 그립니다.
    Screen('EndOpenGL', win);
    Screen('SelectStereoDrawBuffer', win, 0);
    Screen('BeginOpenGL', win);

    % 올바른 가림 처리를 위해 깊이 버퍼(depth-buffer)를 비웁니다.
    glClear(GL.DEPTH_BUFFER_BIT);

    % 실제 도형 그리기를 수행하는 하위 함수를 호출합니다(아래 참고).
    drawShape(ang, theta, rotatev, dotson, normalson);
    
    % 입체 렌더링이 요청되었나요?
    if (stereomode > 0)
        % 예! 카메라 위치만 다르게 해서 이번에는 오른쪽 눈용으로 같은 물체를
        % 다시 렌더링해야 합니다.
                
        % 오른쪽 눈 카메라는 3D 위치 (+eye_halfdist,0,zz)에 있고, 위쪽은 (0,1,0)
        % 방향이며, 월드 좌표계의 원점 (0,0,0)을 바라봅니다.
        glLoadIdentity;
        gluLookAt(+eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);
        % 오른쪽 눈용 이미지 버퍼에 그립니다.
        Screen('EndOpenGL', win);
        Screen('SelectStereoDrawBuffer', win, 1);
        Screen('BeginOpenGL', win);
    
        % 올바른 가림 처리를 위해 깊이 버퍼(depth-buffer)를 비웁니다.
        glClear(GL.DEPTH_BUFFER_BIT);
        
        % 실제 도형 그리기를 수행하는 하위 함수를 호출합니다(아래 참고).
        drawShape(ang, theta, rotatev, dotson, normalson)
    end;
    
    % Psychtoolbox 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 재미 삼아: 모핑 Texture를 구석에 오버레이로 그립니다.
    Screen('DrawTexture', win, morphtexid, [], ScaleRect(Screen('Rect', morphtexid), 0.33, 0.33))
    
    % 이 자극의 그리기가 끝났음을 Psychtoolbox에 알려 그리기를 최적화할 수
    % 있게 합니다.
    Screen('DrawingFinished', win);

    % 모든 그리기 명령을 제출했으니, Flip 전에 나머지 작업을 할 수 있습니다.
    
    % 다음 프레임을 위한 물체의 회전 각도를 계산합니다.
    theta=mod(theta+0.1, 360);
    rotatev=rotatev+0.0001*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));
    
    % 다음 프레임을 위한 간단한 모핑 가중치 벡터를 계산합니다.
    w(1)=(sin(framecount / 100 * 3.1415 * 2) + 1)/2;
    w(2)=1-w(1);

    % 새 가중치 벡터를 바탕으로 다음 프레임의 모핑 도형을 계산합니다.
    moglmorpher('computeMorph', w, morphnormals);

    % 모핑 Texture를 계산하고, 결과를 MOGL에서 사용할 수 있도록
    % Psychtoolbox에서 표준 OpenGL Texture 핸들과 target을 받습니다.
    [morphtexid, gltexid, gltextarget] = moglmorpher('morphTexture', win, w, texid);
    
    if 0
        % 모핑된 기하(geometry) 읽기(readback) 테스트:
        mverts = moglmorpher('getGeometry');
        scatter3(mverts(1,:), mverts(2,:), mverts(3,:));
        drawnow;
    end

    % 키보드 입력을 확인합니다.
    [KeyIsDown, endrt, KeyCode] = KbCheck;
    if KeyIsDown
        if ( KeyIsDown==1 && KeyCode(closer)==1 )
            zz=zz-0.1;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(farther)==1 )
            zz=zz+0.1;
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

        if ( KeyIsDown==1 && KeyCode(quitkey)==1 )
            break;
        end
    end

    % 프레임 애니메이션 카운터를 갱신합니다.
    framecount = framecount + 1;

    % 이번 프레임은 여기까지입니다.

    % 마지막 화면 갱신 이후 'waitframes'번의 refresh가 지난 시점에, 수직
    % 동기(vertical retrace)에 맞춰 렌더링된 이미지를 표시합니다.
    vbl = Screen('Flip', win, vbl + (waitframes - 0.5) * ifi);
    %Screen('Flip', win, 0, 0, 2);
end

vbl = Screen('Flip', win);

% 평균 프레임 속도를 계산해 표시합니다.
fps = framecount / (vbl - tstart) %#ok<NOPRT,NASGU>

% moglmorpher를 초기화합니다.
moglmorpher('reset');

% 온스크린 창을 닫고 다른 모든 리소스를 해제합니다.
%Screen('Flip', win);
sca;

% 이 간단한 데모가 끝났으니 Synctests를 다시 활성화합니다.
Screen('Preference','SkipSyncTests', oldskip);

% 성공적으로 완료했습니다!
return

% drawShape는 실제 도형 그리기를 수행합니다.
function drawShape(ang, theta, rotatev, dotson, normalson)
% OpenGL 명령을 실행하는 각 하위 함수에서는 GL을 "global"로 선언해야 합니다.
global GL
global win

% modelview 행렬을 백업합니다.
glPushMatrix;

% 축을 중심으로 회전을 설정합니다.
glRotated(theta,rotatev(1),rotatev(2),rotatev(3));
glRotated(ang,0,1,0);

% 물체를 계수 a만큼 스케일합니다.
a=0.1;
glScalef(a,a,a);

% moglmorpher를 통해 현재 모핑된 도형을 렌더링합니다.
moglmorpher('render');

% 법선, 메시, 꼭짓점을 위한 추가 시각화 코드입니다.
if (dotson == 1 || dotson == 3)
    % 꼭짓점 위치에 점 마커를 그립니다.
    % 이 목적을 위해 조명을 끕니다.
    glDisable(GL.LIGHTING);
    % 모든 다각형 중 정의 꼭짓점만 그립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.POINT);

    % morpher에게 마지막 도형을 다시 렌더링하도록 요청합니다.
    moglmorpher('render');

    % 도형 렌더링 설정을 되돌립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.FILL);        
    glEnable(GL.LIGHTING);
end;

if (dotson == 2)
    % 밑에 깔린 기하 구조를 시각화하기 위해 연결선을 그립니다.
    % 이 목적을 위해 조명을 끕니다.
    glDisable(GL.LIGHTING);
    % 모든 다각형 중 연결 윤곽선만 그립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.LINE);

    % morpher에게 마지막 도형을 다시 렌더링하도록 요청합니다.
    moglmorpher('render');

    % 도형 렌더링 설정을 되돌립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.FILL);        
    glEnable(GL.LIGHTING);
end;

if (normalson > 0)
    % 물체 위에 표면 법선 벡터를 그립니다.
    glDisable(GL.LIGHTING);
    % 이 용도에는 초록색이 보기 좋습니다.
    glColor3f(0,1,0);

    % morpher에게 마지막 도형의 법선 벡터를 렌더링하도록 요청합니다.
    moglmorpher('renderNormals', normalson);

    % 도형 렌더링 설정을 되돌립니다.
    glEnable(GL.LIGHTING);
    glColor3f(0,0,1);
 end;
 
if (dotson == 3 || dotson == 4)
   % 투영된 화면 공간 꼭짓점 위치를 계산해 가져옵니다.
   vpos = moglmorpher('getVertexPositions', win);
   
   % 투영된 2D 점들을 Matlab figure 창에 플롯합니다.
   vpos(:,2)=RectHeight(Screen('Rect', win)) - vpos(:,2);
	plot(vpos(:,1), vpos(:,2), '.');
   drawnow;
end;

% modelview 행렬을 복원합니다.
glPopMatrix;

% 완료했으니 메인 함수로 돌아갑니다.
return;
