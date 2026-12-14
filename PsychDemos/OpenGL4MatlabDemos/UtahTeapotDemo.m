function UtahTeapotDemo
% UtahTeapotDemo - MATLAB-OpenGL 툴박스 사용법을 보여 주는 데모
%
% 이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서
% 3차원 애니메이션을 수행하는 방법을 보여 줍니다.
% 조명이 켜진 주전자, 이른바 "Utah Teapot"이 무작위로 회전합니다.
%
% 아무 키나 눌러 데모를 중지할 수 있습니다.
%
% 구현상 눈여겨볼 점:
% 스크립트 맨 위에서 InitializeMatlabOpenGL(1)을 호출하면 MATLAB-OpenGL
% 툴박스가 초기화되고, Psychtoolbox에서 3D 그래픽스 지원이 활성화되어
% OpenGL 툴박스와 Psychtoolbox가 제대로 연동됩니다.
%
% 이 호출이 끝나면 모든 OpenGL 함수를 C 프로그래밍 언어와 같거나 매우
% 비슷한 호출 문법으로 MATLAB에서 사용할 수 있습니다. OpenGL 상수는
% C 스타일(예: GL_DEPTH_TEST)과 MATLAB에 최적화된 형식(첫 밑줄을 점으로
% 바꾼 예: GL.DEPTH_TEST)으로 제공됩니다. 앞의 형식은 C로 작성된 OpenGL
% 코드를 복사해 MATLAB M-File에 붙여 넣을 때 편리하지만, 모든 코드를
% 하나의 M-File이나 함수 안에 넣어야만 동작합니다. 뒤의 형식은 각 함수
% 맨 위에 "global GL"과 "global GLU" 명령을 두기만 하면 하위 함수에서도
% 동작합니다. 이런 불편함은 MATLAB 설계상 피할 수 없습니다.
%
% Psychtoolbox의 Onscreen- 또는 offscreen 창에 3D 자극을 그리는 OpenGL 3D
% 그리기 명령을 실행하려면 Screen('BeginOpenGL', windowPtr)을 호출해야
% 합니다. OpenGL 그리기가 끝나고 표준 Screen() 명령을 실행하기 전에는
% Screen('EndOpenGL', windowPtr)을 호출해 3D 그리기가 끝났음을
% Psychtoolbox에 알려야 합니다.
%
% MATLAB으로 복잡한 매개변수를 반환하는 일부 OpenGL 함수는 아직 구현되지
% 않았습니다. 이 부분은 현재 작업 중입니다. 성능도 C++이나 C 같은 컴파일
% 언어로 작성할 때보다 낮습니다. 이는 MATLAB을 쓰기 위해 치러야 하는
% 비용입니다 ;-)
%
% 그 외에는 MATLAB용 OpenGL 사용법이 C 프로그래밍 언어용 OpenGL과
% 같습니다. C에서 OpenGL 코드를 작성해 봤다면 MATLAB+PTB로 옮기는 데
% 전혀 노력이 들지 않을 것입니다. OpenGL을 모른다면 시중의 좋은 책을
% 구하거나 인터넷에 있는 많은 OpenGL 튜토리얼 중 하나를 찾아보세요.
%
% OpenGL Red Book은 OpenGL 프로그래밍 입문과 참고서로 아주 좋습니다.
% Release 1.0은 온라인에서 볼 수 있고, 이후 버전은 좋은 서점에서 구입할
% 수 있습니다.
%
% http://www.opengl.org/documentation/red_book_1.0/
%
% 더 많은 정보와 코드 예제, 튜토리얼, 온라인 문서는 다음에서 확인하세요:
%
% http://www.opengl.org
%
% The OpenGL for Matlab toolbox was developed and contributed under
% GPL license by Prof. Richard F. Murray, University of York, Canada.

%
% 15-Dec-2005 -- created (RFM)
% 21-Jan-2006 -- Modified for use with OpenGL-Psychtoolbox (MK)
% 16-Feb-2006 -- Modified for use with new MOGL (MK)
% 05-Mar-2006 -- Cleaned up for public consumption (MK)

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다:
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

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 종횡비를 구합니다:
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL_LIGHTING);

% 첫 번째 로컬 광원 GL_LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원을 지원하도록 보장되어 있습니다.
glEnable(GL_LIGHT0);

% 양면 조명을 활성화합니다. 다각형의 뒷면도 조명을 받습니다.
glLightModelfv(GL_LIGHT_MODEL_TWO_SIDE,GL_TRUE);

% 깊이 테스트를 통해 올바른 가림 처리를 활성화합니다:
glEnable(GL_DEPTH_TEST);

% 주변광, 확산광, 반사광 반사 계수를 설정해 큐브의 빛 반사 특성을
% 정의합니다:
glMaterialfv(GL_FRONT_AND_BACK,GL_AMBIENT, [ 1 1 1 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_DIFFUSE, [ .78 .57 .11 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SPECULAR, [ 1 1 1 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SHININESS,128);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 해당하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라를 잘 근사합니다.
% 3줄의 코드로 할 수 있는 최선의 근사치입니다 ;-)
glMatrixMode(GL_PROJECTION);
glLoadIdentity;

% 시야각은 시선으로부터 +/- 25도입니다. 0.1 거리 단위보다 가깝거나
% 100 거리 단위보다 먼 물체는 잘리고, 종횡비는 모니터 종횡비에 맞춰
% 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
% 정의합니다:
glMatrixMode(GL_MODELVIEW);
glLoadIdentity;

% 카메라는 3D 위치 (0,0,10)에 있고 위쪽 (0,1,0)을 향하며, 월드 좌표계의
% 원점 (0,0,0)을 주시합니다:
gluLookAt(0,0,10,0,0,0,0,1,0);

% 광원의 위치와 발광 특성을 설정합니다:

% 배경색을 'black'(검은색)으로 설정합니다:
glClearColor(0,0,0,0);

% 광원을 (1,2,3)에 둡니다...
glLightfv(GL_LIGHT0,GL_POSITION,[ 0 0 -100 0 ]);

% 흰색 (1,1,1,1) 확산광을 방출합니다:
glLightfv(GL_LIGHT0,GL_DIFFUSE, [ 1 1 1 1 ]);

% 붉은빛 (1,1,1,1) 반사광을 방출합니다:
glLightfv(GL_LIGHT0,GL_SPECULAR, [ 1 0 0 1 ]);

% 약한 파란빛 (R,G,B) = (0.1, 0.1, 0.1) 주변광도 있습니다:
glLightfv(GL_LIGHT0,GL_AMBIENT, [ .1 .1 .6 1 ]);

% 회전 각도와 회전 축을 초기화합니다
theta=0;
rotatev=[ 0 0 1 ];

% 애니메이션 루프: 키를 누를 때까지 실행합니다...
while (1)
    % 다음 프레임의 회전 각도를 계산합니다:
    theta=mod(theta+0.3,360);
    rotatev=rotatev+0.1*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));

    % 축을 중심으로 한 큐브 회전을 설정합니다:
    glPushMatrix;
    glRotated(theta,rotatev(1),rotatev(2),rotatev(3));

    % 백버퍼를 지웁니다. 올바른 가림 처리를 위해 깊이 버퍼도
    % 함께 정리됩니다:
    glClear;
    
    glutSolidTeapot(1.0);

    glPopMatrix;
    
    % PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
    Screen('Flip', win);

    % 다음 프레임을 그리기 위해 다시 OpenGL 렌더링으로 전환합니다:
    Screen('BeginOpenGL', win);
    
    % 키가 눌렸는지 확인하고, 눌렸으면 종료합니다:
    if KbCheck
        break;
    end;
end

% OpenGL 렌더링을 종료합니다:
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

% 이 간단한 데모 뒤에 Synctests를 다시 활성화합니다:
Screen('Preference','SkipSyncTests',1);

% 잘 끝났습니다!
return
