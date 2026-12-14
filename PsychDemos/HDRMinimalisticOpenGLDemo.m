function HDRMinimalisticOpenGLDemo
% HDRMinimalisticOpenGLDemo - HDR High Dynamic Range 디스플레이에서
% MATLAB-OpenGL toolbox를 사용하는 방법을 시연합니다.
%
% 이 데모는 HDR 지원을 요청하는 PsychImaging 호출과, HDR 디스플레이의
% 큰 동적 범위를 더 잘 활용하기 위한 광원 세기 설정만 빼면 일반
% MinimalisticOpenGLDemo와 같습니다.
%
% 이 데모는 Matlab 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서
% 아주 심심한 3D 렌더링을 수행하는 방법을 보여 줍니다.
%
% 기본 조명과 정확히 하나의 광원으로 비춰진 정적인 공 하나를 표시합니다.
% 이는 원근 투영(perspective projection)으로 무언가 눈에 보이는 것을
% 그리기 위한 최소한의 코드를 보여 주기 위한 것입니다. 정적인 주전자와,
% 원뿔을 지붕으로 얹은 작은 상자도 함께 그립니다.
%
% 그런 다음 키보드 입력을 기다립니다.
%
% 그 뒤 기본적인 texture mapping과 애니메이션을 하는 방법을 보여 줍니다.
% Matlab의 imread() 함수로 파일 시스템에서 지구 표면 JPEG 이미지를
% 불러온 뒤, Screen('MakeTexture')로 Psychtoolbox texture로 변환하고,
% Screen('GetOpenGLTexture')로 이 texture를 표준 OpenGL 호환 texture로
% 제공합니다. 이 표준 texture를 표준 OpenGL 명령으로 구에 적용한 다음,
% 간단한 애니메이션 루프에서 구가 회전하는 객체로 그려집니다.
% --> 회전하는 지구를 보게 됩니다.
%
% 아무 키나 눌러 데모를 중지하면 종료됩니다.
%
% OpenGL 사용에 관한 주요 구현 세부 사항:
%
% 스크립트 맨 위에서 InitializeMatlabOpenGL을 호출하면 Matlab-OpenGL
% toolbox가 초기화되고 Psychtoolbox에서 3D 그래픽 지원이 활성화되어,
% OpenGL toolbox와 Psychtoolbox가 제대로 연동됩니다.
%
% 이 호출 이후 모든 OpenGL 함수를 Matlab에서 C 프로그래밍 언어와 같거나
% 매우 비슷한 호출 문법으로 사용할 수 있습니다. OpenGL 상수는 Matlab에
% 최적화된 형식으로 제공되는데, 첫 번째 밑줄(underscore)이 점(dot)으로
% 바뀝니다. 예를 들어 C 스타일의 GL_DEPTH_TEST 대신 GL.DEPTH_TEST를
% 사용합니다.
%
% Psychtoolbox의 onscreen 또는 offscreen 창에 3D 자극을 그리는 OpenGL 3D
% 그리기 명령을 실행하려면 Screen('BeginOpenGL', windowPtr)을 호출해야
% 합니다. OpenGL 그리기를 마치고 표준 Screen() 명령을 실행하기 전에는
% Screen('EndOpenGL', windowPtr)을 호출해 3D 그리기가 끝났음을
% Psychtoolbox에 알려야 합니다.
%
% Matlab에 복잡한 인자를 반환하는 일부 OpenGL 함수는 아직 구현되지
% 않았습니다. 현재 작업 중인 부분입니다. 성능도 C++나 C 같은 컴파일
% 언어로 작성할 때보다 낮습니다. 이는 Matlab을 쓰기 위해 치러야 하는
% 비용입니다 ;-)
%
% 이 toolbox는 OpenGL 명령을 하나 실행할 때마다 오류가 발생했는지
% 확인합니다. 오류가 있으면 오류 메시지와 함께 스크립트를 중단합니다.
% 코드에 만족하며 속도를 조금이라도 더 내기 위해 이런 오류 검사를
% 끄고 싶다면, 스크립트 맨 위에서 InitializeMatlabOpenGL 대신
% InitializeMatlabOpenGL(0,0)을 호출하면 됩니다. 그러면 자동 오류 검사가
% 비활성화됩니다. 그 뒤에는 원하는 경우 gluErrorString 또는 glGetError
% 명령으로 코드에서 직접 수동 오류 검사를 수행할 수 있습니다.
%
% 그 밖에는 Matlab용 OpenGL 사용법이 C 프로그래밍 언어용 OpenGL과
% 같습니다. C로 OpenGL 코딩을 해 본 적이 있다면 Matlab+PTB 코딩으로의
% 전환은 노력이 거의 들지 않아야 합니다. OpenGL을 모른다면 훌륭한
% 책을 한 권 구하거나 인터넷에 있는 많은 OpenGL 튜토리얼 중 하나를
% 찾아보세요.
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
% The earth surface JPEG-image is taken from the Linux/KDE application
% kdeworldclock. kdeworldclock and its components are licensed under
% GPL. 

% 15-Dec-2005 -- created (RFM)
% 21-Jan-2006 -- Modified for use with OpenGL-Psychtoolbox (MK)
% 16-Feb-2006 -- Modified for use with new MOGL (MK)
% 05-Mar-2006 -- Cleaned up for public consumption (MK)
% 19-Apr-2006 -- Derived from SpinningCubeDemo (MK)
% 05-May-2006 -- Added some demo code for basic texture mapping (MK)

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid = max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL;

% 주 디스플레이 화면에 더블 버퍼링되는 HDR 전체 화면 창을 엽니다:
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'EnableHDR');
[win, winRect] = PsychImaging('OpenWindow', screenid);

% HDR 메타데이터를 평균 장면 휘도 100 nits, 최대 휘도 1000 nits로
% 설정하고, 색 영역(color gamut) 등은 디스플레이 기본 색 영역 그대로
% 둡니다:
PsychHDR('HDRMetadata', win, 0, 100, 1000);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 버텍스 색상에 대한 색상 클램핑(clamping)을 [0; 1] 범위로 막아야 합니다.
% 그렇지 않으면 광원 세기가 최대 1 nit까지만 도달해 어두운 상태가 됩니다:
glClampColorARB(GL.CLAMP_VERTEX_COLOR_ARB, GL.FALSE);

% 화면의 화면 비율(aspect ratio)을 구합니다:
ar=winRect(4)/winRect(3);

% 기본 그리기 색을 노란색 (R,G,B)=(1000,1000,0)으로 설정합니다. 이 색은
% 조명이 비활성화된 경우, 즉 glEnable(GL.LIGHTING) 호출을 주석 처리한
% 경우에만 사용됩니다:
%glColor3f(1000,1000,0);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud shading을 사용하는 로컬 Phong 모델입니다. 다각형의
% 버텍스(꼭짓점)에서의 색 값은 Phong 조명 모델로 계산되고, 다각형 내부
% 영역은 버텍스 색상로부터 선형 보간됩니다. Phong 조명 모델은 주변광
% 반사(방향성이 없는 등방성 빛), 확산광 반사(광원에 대한 위치는
% 중요하지만 관찰자 위치는 중요하지 않음), 정반사(하이라이트를 위한
% 이상적인 거울 반사)를 포함한 실제 세계 조명의 거친 근사입니다.
%
% 이 모델은 객체 간의 관계를 전혀 고려하지 않습니다. (자기)가림,
% (자기)그림자, 객체 간 빛의 상호 반사 효과는 무시됩니다. 그림자, 상호
% 반사, 전역 조명(global illumination)이 필요하면 고급 OpenGL 렌더링과
% shading 기법을 배워 직접 실시간 그림자·조명 모델을 구현하거나, Maya,
% Blender, Radiance, 3D Studio Max 같은 그래픽 패키지에서 장면의 일부를
% 오프라인으로 계산해야 합니다...
%
% shape from shading 연구를 하려면 로컬 조명 모델과 전역 조명 모델의
% 차이를 이해하는 것이 매우 중요합니다!!!
glEnable(GL.LIGHTING);

% 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원(GL.LIGHT0, ..., GL.LIGHT7)을 지원하도록 보장됩니다:
glEnable(GL.LIGHT0);

% 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를
% 활성화합니다:
glEnable(GL.DEPTH_TEST);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 대응하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라에 대한 좋은
% 근사입니다. 뭐, 3줄의 코드로 할 수 있는 가장 좋은 근사치죠 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

% 시선 방향에서 25도의 시야각(field of view)을 사용합니다. 0.1 거리
% 단위보다 가깝거나 100 거리 단위보다 먼 객체는 잘려 나가 그려지지
% 않습니다. 화면 비율은 모니터의 화면 비율에 맞춰 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰(modelview) 행렬을 설정합니다. 가상 카메라의 위치, 방향,
% 바라보는 방향을 정의합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 점 광원은 (x,y,z) == (1,2,3) 위치에 있습니다...
glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);
glLightfv(GL.LIGHT0,GL.AMBIENT,[ 10 10 10 0 ]);
glLightfv(GL.LIGHT0,GL.DIFFUSE,[ 100 100 100 0 ]);
glLightfv(GL.LIGHT0,GL.SPECULAR,[ 1000 1000 1000 0 ]);

% 카메라는 3D 위치 (3,3,5)에 있고, 위쪽은 (0,1,0)을 향하며, 월드 좌표계의
% 원점 (0,0,0)을 주시합니다:
% OpenGL 좌표계는 다음과 같은 오른손 좌표계입니다:
% 기본 원점은 디스플레이 중앙에 있습니다.
% 양의 x축은 수평으로 오른쪽을 향합니다.
% 양의 y축은 수직으로 위쪽을 향합니다.
% 양의 z축은 디스플레이 화면 표면에 수직이며 관찰자를 향합니다.
gluLookAt(3,3,5,0,0,0,0,1,0);

% 배경 지우기 색을 '검정'으로 설정합니다. (R,G,B,A)=(0,0,0,0):
glClearColor(0,0,0,0);

% 백버퍼를 지웁니다. 올바른 가림 처리를 위해 깊이 버퍼(depth buffer)도
% 함께 지워집니다. 장면을 다시 그릴 때마다(예: 애니메이션 루프에서)
% 깊이 버퍼를 glClear로 지워야 합니다. 그렇지 않으면 가림 처리가
% 이상하게 망가집니다...
glClear;
    
% 미리 정의된(내장) 객체인 Utah 주전자를 크기 0.5 단위로 그립니다.
glutSolidTeapot(0.5);

% z 방향으로 +2 단위만큼 이동합니다:
glTranslatef(0, 0, +2);

% 다음 객체들의 색, 더 정확히는 재질의 빛 반사 특성을 초록빛으로
% 바꿉니다. 주변광과 확산광 반사 특성만 바꾸며, 정반사 색은 기본값인
% "흰색"으로 둡니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.0 0.600 0.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 0.0 0.600 0.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SHININESS, 100);

% 반지름 0.25의 구를 그립니다:
glutSolidSphere(0.25, 100, 100);

% 구의 위치에서 양의 x 방향으로 1.5 단위 이동하고, z 방향으로는
% -1만큼 뒤로 이동합니다:
glTranslatef(1.5, 0, -1);

% 다음 객체들의 색, 더 정확히는 재질의 빛 반사 특성을 파란색으로
% 바꿉니다. 주변광과 확산광 반사 특성만 바꾸며, 정반사 색은 기본값인
% "흰색"으로 둡니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.0 0.0 1.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 0.0 0.0 1.0 1 ]);

% 약간의 입방체를 그립니다:
glutSolidCube(0.25);

% 위쪽(양의 y 방향)으로 이동합니다:
glTranslatef(0, 0.125, 0);

% 기준 좌표계(따라서 이 줄 이후에 그려지는 모든 객체)를 현재 x축
% (1,0,0)을 중심으로 -90도 회전합니다:
glRotatef(-90, 1, 0, 0);

% 재질의 반사 특성을 다시 빨간색으로 바꿉니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 1.0 0.0 0.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 1.0 0.0 0.0 1 ]);

% 그리고 입방체 위에 원뿔을 그립니다:
glutSolidCone(0.25, 0.25, 100, 100);

% PTB 창에 대한 OpenGL 렌더링을 마칩니다. 그러면 Screen의 표준 2D 그리기
% 함수로 돌아가고 OpenGL 오류를 확인합니다:
Screen('EndOpenGL', win);

% 다음 수직 귀선(vertical retrace)에 렌더링된 이미지를 표시합니다:
Screen('Flip', win);
    
% 키보드 입력을 기다립니다.
KbWait;
% 키보드에서 손을 뗄 때까지 기다립니다:
while KbCheck; end;

% 이제 반지름 1.0의 단단하고 회전하는 textured 구를 그립니다.

% 구에 적용할 texture를 준비합니다. 이미지 파일에서 불러와 생성합니다:
myimg = imread([PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/earth_512by256.jpg']);
%myimg = double(myimg) * 0.01;

% 'MakeTexture'를 호출할 때 enforcepot 플래그를 1로 설정해 이미지로부터
% 특별한 power-of-two texture를 만듭니다. GL_TEXTURE_2D texture(즉,
% power of two texture)는 OpenGL에서 특히 다루기 쉽습니다. enforcepot
% 플래그를 사용할 때는 texture 이미지 'myimg'의 너비와 높이가 정확히
% 2의 거듭제곱이어야 합니다. 그렇지 않으면 이 명령은 실패합니다. 이미지
% 너비와 높이로 허용되는 값은 예를 들어 1, 2, 4, 8, 16, 32, 64, 128, 256,
% 512, 1024, 2048이며, 일부 고급 그래픽 카드에서는 4096 픽셀까지
% 가능합니다. 이 예제 이미지는 512 x 256 픽셀 크기입니다...
% Psychtoolbox는 임의 크기의 직사각형 texture도 지원합니다. 이른바
% GL_TEXTURE_RECTANGLE_2D texture이며, 보통 Screen의 그리기 명령에
% 사용되지만 표준 OpenGL 코드에서는 다루기가 더 어렵습니다...
mytex = Screen('MakeTexture', win, myimg, [], 1, 0);

% PTB texture에 대한 OpenGL 핸들을 가져옵니다. "일반" OpenGL 코드에서
% texture를 사용하려면 이 핸들이 필요합니다:
[gltex, gltextarget] = Screen('GetOpenGLTexture', win, mytex);

% onscreen 창에 대한 OpenGL 렌더링을 다시 시작합니다:
Screen('BeginOpenGL', win);

% 이 유형의 texture에 texture mapping을 활성화합니다...
glDisable(GL.TEXTURE_2D);
glDisable(GL.TEXTURE_RECTANGLE_EXT);
glEnable(gltextarget);
% texture를 바인딩해 이후의 모든 객체에 적용되도록 합니다:
glBindTexture(gltextarget, gltex);

% texture의 texel 색 값이 조명 모델로 계산된 색을 변조(modulate)하도록
% 합니다:
glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);

% 클램핑 동작은 주기적으로 반복(cyclic repeat)되도록 합니다:
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.REPEAT);
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.REPEAT);

% 축소(minification)와 확대(magnification) 필터를 설정합니다.
% 동작에 꼭 필요합니다!
glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR);
glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);

% 객체의 기본 "색"을 흰색으로 설정해 texture와 객체 조명이 잘
% 상호작용하도록 합니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ .1 .1 .1 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ .4 .4 .4 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SPECULAR, [ 1 1 1 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SHININESS, 100);
% 가상 카메라와 모든 기하 변환을 초기화합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 카메라 위치를 다시 설정합니다(위 참고):
gluLookAt(0,0,5,0,0,0,0,1,0);

% 구를 quadric 객체로 만듭니다. 단순한 glutSolidSphere 명령은 구에
% texture mapping을 위한 texture 좌표를 자동으로 할당하지 않기 때문에
% 필요합니다.
% mysphere는 모든 quadric 함수에 전달해야 하는 핸들입니다:
mysphere = gluNewQuadric;

% quadric 객체에 대한 texture 좌표 자동 생성을 활성화합니다:
gluQuadricTexture(mysphere, GL.TRUE); 

% 객체에 약간의 정적 회전을 적용해 보기 좋은 방향으로 만듭니다.
% 기본적으로 회전하는 지구를 실제 우주에서의 방향과 대략 맞도록
% 회전시키는 것입니다...
% 먼저 x축을 중심으로 -90도...
glRotatef(-90, 1,0,0);

% ...그다음 새로 회전된 y축을 중심으로 18도...
glRotatef(18,0,1,0);

% 이제 작은 애니메이션 루프입니다. 이 루프는 키를 누를 때까지 실행됩니다.
% 객체를 몇 도씩 회전하고(실제로는 그려질 모든 객체에 회전 변환을
% 적용하고), 새 방향으로 다시 그립니다:
while ~KbCheck
  % 백버퍼와 깊이 버퍼를 지웁니다:
  glClear;

  % 새 z축 (0,0,1)을 중심으로 회전 각도를 0.1도씩 증가시킵니다:
  glRotatef(0.1, 0, 0, 1);

  % 반지름 0.7의 textured sphere-quadric을 그립니다. OpenGL은 모든 곡면
  % (즉, 구)을 평면 삼각형으로 근사해야 하므로, 구를 고도(elevation) 방향
  % 100개 조각과 방위(azimuth) 방향 100개 섹터로 분할하도록 지정합니다.
  % 값이 클수록 근사가 더 좋아지지만 그리는 데 시간이 더 걸립니다.
  % 인생은 선택의 연속입니다...
  gluSphere(mysphere, 0.7, 1000, 1000);

  % PTB 창에 대한 OpenGL 렌더링을 마칩니다. 그러면 Screen의 표준 2D 그리기
  % 함수로 돌아가고 OpenGL 오류를 확인합니다:
  Screen('EndOpenGL', win);

  % 다음 retrace에 새 이미지를 표시합니다:
  Screen('Flip', win);

  % 다음 프레임을 그리기 위해 flip 후 OpenGL 렌더링을 다시 시작합니다...
  Screen('BeginOpenGL', win);

  % 다음 그리기 루프 반복을 준비합니다...
end;

% 그리기 루프가 끝났습니다:

% 구 객체를 삭제합니다:
gluDeleteQuadric(mysphere);

% texture 선택을 해제합니다...
glBindTexture(gltextarget, 0);

% ...그리고 texture mapping을 비활성화합니다:
glDisable(gltextarget);

% OpenGL 렌더링 종료...
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
Screen('CloseAll');

% 끝!
return
