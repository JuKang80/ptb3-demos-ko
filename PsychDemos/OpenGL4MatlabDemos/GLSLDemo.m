function GLSLDemo
% GLSLDemo - Psychtoolbox에서 GLSL OpenGL Shading Language의 사용을
% 시연합니다.
%
% OpenGL Shading Language(GLSL)를 사용하면 그래픽 하드웨어 자체에 업로드되는
% 특수 프로그램을 작성할 수 있습니다. 이 프로그램들은 그래픽 하드웨어에서
% 매우 효율적으로 실행됩니다. 소위 Vertex-Shader는 정점(vertex)마다 한 번씩
% 실행되며, 정점별 속성(예: 변위, 색상, 법선 벡터)을 계산하고 조작합니다.
% 소위 Fragment-Shader는 백버퍼에 그려지는 각각의 프래그먼트(또는 픽셀)마다
% 실행됩니다. 이를 통해 사용자만의 조명 모델을 구현하거나 이미지에
% 이미지 처리를 수행할 수 있습니다.
%
% GLSL 프로그램의 문법은 C 프로그래밍 언어와 매우 비슷합니다. 기본적으로는
% C 언어에 행렬·벡터 연산과 전형적인 그래픽스 용도의 함수가 더해진 형태입니다.
%
% 특정 그래픽 하드웨어는 vertex-shader만 지원하거나 fragment-shader만
% 지원하거나 아예 둘 다 지원하지 않을 수도 있습니다. 이런 기능들은
% 컴퓨터 그래픽스 분야에서 아직 비교적 새로운 기능이므로, 이 데모가 아예
% 실행되지 않거나 일부 셰이더가 실패하거나 예상치 못한 결과를 낼 수 있습니다.
% GLSL을 사용하려면 컴퓨터에 최신 그래픽 하드웨어가 갖춰져 있어야 합니다.
%
% 이 데모는 여러 셰이더를 불러와 여러 객체에 적용하면서 몇 가지 시각적
% 효과를 보여 줍니다. 초기 베타 코드이므로 너무 많은 것을 기대하지 마세요.
% 주로 Psychtoolbox에서 셰이더 프로그래밍을 어떻게 시작하는지 보여 주는
% 용도입니다.
%
% 'n' 키를 누르면 서로 다른 객체들 사이를 전환합니다.
% SPACE 키를 누르면 서로 다른 셰이더들 사이를 전환합니다.
% 그 밖의 다른 키를 누르면 데모를 중지합니다.

% GLSL의 온라인 명세는 다음에서 확인할 수 있습니다:
% <http://www.opengl.org/documentation/glsl/>
%
% 다음:
% <http://www.lighthouse3d.com/opengl/glsl/index.php?intro>
% 은 GLSL로 들어가기에 아주 좋은 소개 자료입니다.
%
% 그 밖에는 Addison Wesley에서 나온 GLSL 표준서가 있습니다:
% "OpenGL(R) Shading Language (2nd Edition)"은
% "The Orange book"이라고도 불립니다.
%

% Written by Mario Kleiner.

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다?
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% 이 간단한 데모에서는 Synctests를 비활성화합니다:
Screen('Preference','SkipSyncTests',1);

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL(1);

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
[win , winRect] = Screen('OpenWindow', screenid);

% GLSL을 지원하는 시스템에서 실행 중인지 확인합니다. 지원하지 않으면 중단합니다.
AssertGLSL;

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 화면 비율(aspect ratio)을 구합니다:
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL_LIGHTING);
glEnable(GL_NORMALIZE);

% 첫 번째 로컬 광원 GL_LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원을 지원하도록 보장되어 있습니다.
glEnable(GL_LIGHT0);
glEnable(GL_LIGHT1);

% 양면 조명을 활성화합니다. 다각형의 뒷면도 조명을 받습니다.
glLightModelfv(GL_LIGHT_MODEL_LOCAL_VIEWER, GL_TRUE);

% 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
glEnable(GL_DEPTH_TEST);

% 주변광(ambient), 확산광(diffuse), 반사광(specular)의 반사 계수를 설정하여
% 큐브의 빛 반사 속성을 정의합니다:
glMaterialfv(GL_FRONT_AND_BACK,GL_AMBIENT, [ 0.88 0.1 0.88 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_DIFFUSE, [ .22 .27 .9 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SPECULAR, [ 1 1 1 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SHININESS, 2);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 대응하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라에 대한 좋은 근사입니다.
% 뭐, 3줄의 코드로 할 수 있는 가장 좋은 근사치죠 ;-)
glMatrixMode(GL_PROJECTION);
glLoadIdentity;

% 시선 방향에서 좌우 +/- 25도의 시야각(field of view)을 사용합니다.
% 0.1 거리 단위보다 가깝거나 100 거리 단위보다 먼 객체는 잘려 나가며,
% 화면 비율은 모니터의 화면 비율에 맞춰 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰(modelview) 행렬을 설정합니다. 가상 카메라의 위치, 방향,
% 바라보는 방향을 정의합니다:
glMatrixMode(GL_MODELVIEW);
glLoadIdentity;

% 카메라는 3D 위치 (0,0,10)에 있고, 위쪽은 (0,1,0)을 향하며,
% 월드 좌표계의 원점 (0,0,0)을 주시합니다:
gluLookAt(0,0,10,0,0,0,0,1,0);

% 광원의 위치와 발광 속성을 설정합니다:

% 배경색을 '검정'으로 설정합니다:
glClearColor(0,0,0,0);

% 광원을 (1,2,3)에 배치합니다...
glLightfv(GL_LIGHT0,GL_POSITION,[ 20 200 20 0 ]);
% 흰색 (1,1,1,1) 확산광을 방출합니다:
glLightfv(GL_LIGHT0,GL_DIFFUSE, [ 0.4 0.4 0.9 1 ]);
% 붉은빛 (1,1,1,1) 반사광을 방출합니다:
glLightfv(GL_LIGHT0,GL_SPECULAR, [ 1 1 1 1 ]);
% 파란빛도 약간 (R,G,B) = (0.1, 0.1, 0.1) 있지만
% 주변광(ambient light)으로 존재합니다:
glLightfv(GL_LIGHT0,GL_AMBIENT, [ .0 .0 .9 1 ]);

% 광원을 (1,2,3)에 배치합니다...
glLightfv(GL_LIGHT1,GL_POSITION,[ 20 -200 20 0 ]);
% 흰색 (1,1,1,1) 확산광을 방출합니다:
glLightfv(GL_LIGHT1,GL_DIFFUSE, [ 0.8 0.8 0.2 1 ]);
% 붉은빛 (1,1,1,1) 반사광을 방출합니다:
glLightfv(GL_LIGHT1,GL_SPECULAR, [ 1 1 1 1 ]);
% 파란빛도 약간 (R,G,B) = (0.1, 0.1, 0.1) 있지만
% 주변광(ambient light)으로 존재합니다:
glLightfv(GL_LIGHT1,GL_AMBIENT, [ .0 .0 .9 1 ]);

glEnable(GL_NORMALIZE);

% GLSL 설정:
glGetError;

% 데모 셰이더 디렉터리에서 모든 GLSL 셰이더 쌍을 불러오고,
% 각각에 대한 GLSL 프로그램을 만듭니다. LoadGLSLProgramFromFiles는 편의
% 함수로, 텍스트 파일에서 단일 또는 여러 셰이더를 불러와 GLSL 프로그램으로
% 컴파일 및 링크하고 오류를 확인한 뒤, 문제가 없으면 glUseProgram()으로
% GLSL 프로그램을 활성화하는 데 사용할 핸들을 반환합니다:
shaderpath = [PsychtoolboxRoot '/PsychDemos/OpenGL4MatlabDemos/GLSLDemoShaders/'];
glsl(1)=LoadGLSLProgramFromFiles([shaderpath 'Flattenshader'],1);
glsl(2)=LoadGLSLProgramFromFiles([shaderpath 'Pointlightshader'],1);
glsl(3)=LoadGLSLProgramFromFiles([shaderpath 'Toonshader'],1);
glsl(4)=LoadGLSLProgramFromFiles([shaderpath 'Brickshader'],1);

gluErrorString

% 프로그램을 활성화합니다:
glUseProgram(glsl(1));
programid = glsl(1);
programmax = length(glsl);
gluErrorString

% 회전량과 회전 방향을 초기화합니다
theta=0;
rotatev=[ 0 0 1 ];

objectid=0;

% 애니메이션 루프: 키를 누를 때까지 실행합니다...
while (1)
    % 다음 프레임의 회전 각도를 계산합니다:
    theta=mod(theta+0.03,360);
    rotatev=rotatev+0.01*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));

    % 축을 중심으로 하는 큐브 회전을 설정합니다:
    glPushMatrix;
    glRotated(theta,rotatev(1),rotatev(2),rotatev(3));

    % 백버퍼를 지웁니다. 이는 올바른 가림 처리를 위해
    % 깊이 버퍼(depth buffer)도 함께 비웁니다:
    glClear;
    switch mod(objectid, 8)
        case 0
            glutSolidCube(1.0);
        case 1
            glutSolidTeapot(1.0);
        case 2
            glutSolidSphere(1, 50, 10);
        case 3
            glutSolidTorus( 0.7, 1, 100, 100 )
        case 4
            glutWireCube(1.0);
        case 5
            glutWireTeapot(1.0);
        case 6
            glutWireSphere(1, 50, 10);
        case 7
            glutWireTorus( 0.7, 1, 100, 100 )
    end;

    glPopMatrix;
    
    % PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
    Screen('Flip', win);

    % 다음 프레임을 그리기 위해 다시 OpenGL 렌더링으로 전환합니다:
    Screen('BeginOpenGL', win);
    
    % 키보드 입력을 확인하고, 눌렸으면 종료합니다:
    [keydown secs keycode]=KbCheck;
    if keydown
        if keycode(KbName('n'))
            % objectid를 전환합니다:
            objectid=objectid+1;
        elseif keycode(KbName('space'))
            % GLSL 셰이더 사용을 전환/변경합니다:
            programid = mod(programid + 1, programmax+1);

            if programid > 0
                % 셰이더를 활성화합니다:
                glUseProgram(glsl(programid));
            else
                % 셰이더를 비활성화합니다:
                glUseProgram(0);
            end;            
        else
            break;
        end;
        % 키 입력의 중복 반응을 방지합니다(디바운스):
        while KbCheck; end;
    end;
end

% OpenGL 렌더링을 종료합니다:
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

% 이 간단한 데모가 끝난 뒤 Synctests를 다시 활성화합니다:
Screen('Preference','SkipSyncTests',1);

% 잘 끝났습니다!
return
