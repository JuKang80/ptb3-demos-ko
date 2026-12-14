function SpinningCubeDemo
% SpinningCubeDemo - MATLAB-OpenGL 툴박스의 사용을 시연합니다
%
% 이 데모는 Matlab 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서
% 멋진 3D 애니메이션을 수행하는 방법을 보여 줍니다.
% 무작위로 회전하는 텍스처가 입혀진 큐브를 보여 줍니다. 큐브의 여섯 면에는
% 파일에서 불러온 이진 텍스처 데이터가 텍스처로 입혀집니다.
%
% 아무 키나 누르면 데모를 중지합니다.
%
% 주요 구현 세부 사항:
% 스크립트 상단에서 InitializeMatlabOpenGL(1)을 호출하면
% Matlab-OpenGL 툴박스를 초기화하고 Psychtoolbox의 3D 그래픽 지원을
% 활성화하여, OpenGL 툴박스와 Psychtoolbox가 적절히 연동되도록 합니다.
%
% 이 호출 이후 모든 OpenGL 함수는 C 프로그래밍 언어와 같거나 매우 유사한
% 호출 문법으로 Matlab에서 사용할 수 있게 됩니다. OpenGL 상수도 C 스타일
% (예: GL_DEPTH_TEST)과 Matlab에 최적화된 형식(첫 번째 밑줄을 점으로 바꾼
% 예: GL.DEPTH_TEST)으로 제공됩니다. 전자의 스타일은 C로 작성된 OpenGL
% 코드를 복사·붙여넣기하여 Matlab M-File에서 쓰기 더 편리하지만, 모든 코드를
% 하나의 M-File 또는 함수 안에 넣어야만 동작합니다. 두 번째 스타일은 각
% 함수 상단에 "global GL"과 "global GLU" 명령을 두면 하위 함수에서도
% 동작합니다... 이런 불편함은 Matlab의 설계상 피할 수 없습니다.
%
% OpenGL 3D 그리기 명령을 실행하여 Psychtoolbox의 Onscreen 또는 offscreen
% 창에 3D 자극을 그리려면 Screen('BeginOpenGL', windowPtr)을 호출해야 합니다.
% OpenGL 그리기가 끝난 뒤 그리고 일반 Screen() 명령을 실행하기 전에는
% Screen('EndOpenGL', windowPtr)을 호출하여 Psychtoolbox에 3D 그리기가
% 끝났음을 알려야 합니다.
%
% Matlab에 복잡한 매개변수를 반환하는 일부 OpenGL 함수는 아직 구현되지
% 않았습니다. 현재 개발 중입니다. 성능도 C++나 C 같은 컴파일 언어로 코딩할
% 때보다 낮을 것입니다. 이는 Matlab을 쓰기 위해 치러야 하는 비용이죠 ;-)
%
% 그 외에는 Matlab용 OpenGL의 사용법은 C 프로그래밍 언어용 OpenGL과
% 같습니다. C로 OpenGL 코딩을 해 본 적이 있다면 Matlab+PTB로 넘어오는 데
% 노력이 거의 들지 않을 것입니다. OpenGL을 모른다면 좋은 책을 구하거나
% 인터넷의 수많은 OpenGL 튜토리얼 중 하나를 찾아보세요.
%
% OpenGL Red Book은 OpenGL 프로그래밍에 좋은 입문서이자 참고서입니다.
% Release 1.0은 온라인에서 구할 수 있고, 이후 판은 좋은 서점에서
% 구매할 수 있습니다:
%
% http://www.opengl.org/documentation/red_book_1.0/
%
% 더 많은 정보, 코드 예제, 튜토리얼, 온라인 문서는 다음에서 확인하세요:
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
% 06-Apr-2013 -- Make compatible with OpenGL-ES1.1. (MK)

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다?
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL(1);

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
[win , winRect] = Screen('OpenWindow', screenid);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 화면 비율(aspect ratio)을 구합니다:
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL_LIGHTING);

% 첫 번째 로컬 광원 GL_LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원을 지원하도록 보장되어 있습니다.
glEnable(GL_LIGHT0);

% 양면 조명을 활성화합니다. 다각형의 뒷면도 조명을 받습니다.
glLightModelfv(GL_LIGHT_MODEL_TWO_SIDE,GL_TRUE);

% 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
glEnable(GL_DEPTH_TEST);

% 주변광(ambient), 확산광(diffuse), 반사광(specular)의 반사 계수를 설정하여
% 큐브의 빛 반사 속성을 정의합니다:
glMaterialfv(GL_FRONT_AND_BACK,GL_AMBIENT, [ .33 .22 .03 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_DIFFUSE, [ .78 .57 .11 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SHININESS,27.8);

% 2D 텍스처 매핑을 활성화하여 큐브의 면에 멋진 이미지를
% 입힙니다:
glEnable(GL_TEXTURE_2D);

% 텍스처 6개를 생성하고 핸들을 벡터 'texname'에 저장합니다
texname=glGenTextures(6);

% 여섯 텍스처의 이진 픽셀 데이터를 담은 이진 파일을 불러옵니다:
matdemopath = [PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/mogldemo.mat'];
load(matdemopath, 'face')

% 큐브의 여섯 면 모두에 텍스처를 설정합니다:
for i=1:6,
    % 바인딩하여 i번째 텍스처를 활성화합니다:
    glBindTexture(GL_TEXTURE_2D,texname(i));
    % matlab 행렬 'tx'에 이미지를 계산합니다
    f=max(min(128*(1+face{i}),255),0);
    tx=repmat(flipdim(f,1),[ 1 1 3 ]);
    tx=permute(flipdim(uint8(tx),1),[ 3 2 1 ]);
    % 행렬 'tx'의 이미지를 i번째 텍스처에 할당합니다:
    glTexImage2D(GL_TEXTURE_2D,0,GL_RGB,256,256,0,GL_RGB,GL_UNSIGNED_BYTE,tx);
    % 텍스처 래핑(wrapping) 방식을 설정합니다:
    glTexParameterfv(GL_TEXTURE_2D,GL_TEXTURE_WRAP_S,GL_REPEAT);
    glTexParameterfv(GL_TEXTURE_2D,GL_TEXTURE_WRAP_T,GL_REPEAT);
    % 텍스처 필터링을 설정합니다:
    glTexParameterfv(GL_TEXTURE_2D,GL_TEXTURE_MAG_FILTER,GL_NEAREST);
    glTexParameterfv(GL_TEXTURE_2D,GL_TEXTURE_MIN_FILTER,GL_NEAREST);
    % 텍스처 적용 함수를 선택합니다. 큐브 면의 빛 반사 속성을
    % 조절(modulate)하도록 합니다:
    glTexEnvfv(GL_TEXTURE_ENV,GL_TEXTURE_ENV_MODE,GL_MODULATE);
end

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 대응하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라에 대한 좋은 근사입니다.
% 뭐, 3줄의 코드로 할 수 있는 가장 좋은 근사치죠 ;-)
glMatrixMode(GL_PROJECTION);
glLoadIdentity;
% 시선 방향에서 25도의 시야각(field of view)을 사용합니다. 0.1 거리
% 단위보다 가깝거나 100 거리 단위보다 먼 객체는 잘려 나가며,
% 화면 비율은 모니터의 화면 비율에 맞춰 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰(modelview) 행렬을 설정합니다. 가상 카메라의 위치, 방향,
% 바라보는 방향을 정의합니다:
glMatrixMode(GL_MODELVIEW);
glLoadIdentity;

% 카메라는 3D 위치 (3,3,5)에 있고, 위쪽은 (0,1,0)을 향하며,
% 월드 좌표계의 원점 (0,0,0)을 주시합니다:
gluLookAt(3,3,5,0,0,0,0,1,0);

% 광원의 위치와 발광 속성을 설정합니다:

% 배경색을 '검정'으로 설정합니다:
glClearColor(0,0,0,0);

% 광원을 (1,2,3)에 배치합니다...
glLightfv(GL_LIGHT0,GL_POSITION,[ 1 2 3 0 ]);
% 흰색 (1,1,1,1) 확산광을 방출합니다:
glLightfv(GL_LIGHT0,GL_DIFFUSE, [ 1 1 1 1 ]);

% 흰색이지만 약간의 (R,G,B) = (0.1, 0.1, 0.1) 주변광(ambient light)도
% 존재합니다:
glLightfv(GL_LIGHT0,GL_AMBIENT, [ .1 .1 .1 1 ]);

% 회전량과 회전 방향을 초기화합니다
theta=0;
rotatev=[ 0 0 1 ];

% 애니메이션 루프: 키를 누를 때까지 실행합니다...
while (1)
    % 다음 프레임의 회전 각도를 계산합니다:
    theta=mod(theta+0.3,360);
    rotatev=rotatev+0.1*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));

    % 축을 중심으로 하는 큐브 회전을 설정합니다:
    glPushMatrix;
    glRotatef(theta,rotatev(1),rotatev(2),rotatev(3));

    % 백버퍼를 지웁니다. 이는 올바른 가림 처리를 위해
    % 깊이 버퍼(depth buffer)도 함께 비웁니다:
    glClear;
    
    % 하위 함수 cubeface(아래 참고)가 큐브의 한 면을 그리므로,
    % 서로 다른 설정으로 여섯 번 호출합니다:
    cubeface([ 4 3 2 1 ],texname(1));
    cubeface([ 5 6 7 8 ],texname(2));
    cubeface([ 1 2 6 5 ],texname(3));
    cubeface([ 3 4 8 7 ],texname(4));
    cubeface([ 2 3 7 6 ],texname(5));
    cubeface([ 4 1 5 8 ],texname(6));
    glPopMatrix;
    
    % PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
    Screen('Flip', win);

    % 다음 프레임을 그리기 위해 다시 OpenGL 렌더링으로 전환합니다:
    Screen('BeginOpenGL', win);
    
    % 키보드 입력을 확인하고, 눌렸으면 종료합니다:
    if KbCheck
        break;
    end;
end

% 할당된 모든 OpenGL 텍스처를 삭제합니다:
glDeleteTextures(length(texname),texname);

% OpenGL 렌더링을 종료합니다:
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

% 잘 끝났습니다!
return

% 텍스처가 입혀진 큐브의 한 면을 그리는 하위 함수:
% 벡터 'i'의 인덱스로 정의되는 사각형 다각형을 그리고
% 여기에 텍스처 이미지 'tx'를 적용합니다:
function cubeface( i, tx )

% OpenGL 상수에 접근하려고 합니다. 이 상수들은 전역 변수
% GL에 정의되어 있습니다. GLU 상수와 AGL 상수도 변수 GLU와 AGL에서
% 사용할 수 있습니다...
global GL

% 벡터 v는 인덱스를 면 모서리의 3D 위치로 매핑합니다:
v=[ 0 0 0 ; 1 0 0 ; 1 1 0 ; 0 1 0 ; 0 0 1 ; 1 0 1 ; 1 1 1 ; 0 1 1 ]'-0.5;
% 표면 법선 벡터(surface normal vector)를 계산합니다. 올바른 조명 계산에 필요합니다:
n=cross(v(:,i(2))-v(:,i(1)),v(:,i(3))-v(:,i(2)));

% 그리기에 사용할 텍스처 'tx'를 바인딩(선택)합니다:
glBindTexture(GL.TEXTURE_2D,tx);

% 새 사각형(quad) 그리기를 시작합니다:
glBegin(GL.QUADS);

% 이 다각형 표면의 법선 벡터로 n을 지정합니다:
glNormal3f(n(1), n(2), n(3));

% 텍스처 좌표와 3D 위치를 지정하여 정점 1을 정의합니다:
glTexCoord2f(0, 0);
glVertex3f(v(1,i(1)),v(2,i(1)),v(3,i(1)));
% 텍스처 좌표와 3D 위치를 지정하여 정점 2를 정의합니다:
glTexCoord2f(1, 0);
glVertex3f(v(1,i(2)),v(2,i(2)),v(3,i(2)));
% 텍스처 좌표와 3D 위치를 지정하여 정점 3을 정의합니다:
glTexCoord2f(1, 1);
glVertex3f(v(1,i(3)),v(2,i(3)),v(3,i(3)));
% 텍스처 좌표와 3D 위치를 지정하여 정점 4를 정의합니다:
glTexCoord2f(0, 1);
glVertex3f(v(1,i(4)),v(2,i(4)),v(3,i(4)));
% 이 다각형 그리기를 마칩니다:
glEnd;

% 메인 함수로 돌아갑니다:
return
