function MinimalisticOpenGLDemo(multiSample, imagingPipeline, checkerBoardTexture, doAccumulate, hdr)
% MinimalisticOpenGLDemo([multiSample][, imagingPipeline][, checkerBoardTexture][, doAccumulate=0][, hdr=0])
%
% 이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서
% 아주 심심한 3D 렌더링을 수행하는 방법을 보여 줍니다.
%
% 기본 조명과 정확히 하나의 광원으로 비춘, 정적인 공 하나를 보여 줍니다.
% 이는 원근 투영으로 눈에 보이는 무언가를 그리는 데 필요한 최소한의 코드를
% 보여 주기 위한 것입니다. 정적인 주전자와 지붕처럼 원뿔을 올린 작은
% 상자도 그립니다.
%
% 그다음 키보드 입력을 기다립니다.
%
% 그다음 기본적인 Texture 매핑과 애니메이션 방법을 보여 줍니다.
% 파일 시스템에서 MATLAB의 imread() 함수로 지구 표면 JPEG 이미지를 불러온
% 뒤, Screen('MakeTexture')로 Psychtoolbox Texture로 변환하고,
% Screen('GetOpenGLTexture')로 이 Texture를 표준 OpenGL 호환 Texture로
% 제공합니다. 이 표준 Texture는 표준 OpenGL 명령으로 구체에 적용되고,
% 마지막으로 간단한 애니메이션 루프에서 구체를 회전하는 객체로 그립니다.
% --> 회전하는 지구를 보게 됩니다.
%
% 아무 키나 눌러 데모를 중지하면 종료됩니다.
%
% 선택적 매개변수 'multiSample'을 사용하면 이를 지원하는 하드웨어에서
% 픽셀당 'multiSample'개의 샘플로 안티앨리어싱된 그리기를 활성화할 수
% 있습니다.
%
% 선택적 매개변수 'imagingPipeline'은 (0이 아닌 값으로 설정하면)
% PTB 이미징 파이프라인(image processing pipeline)을 활성화하며, 이를
% 시험해 보기 위한 용도입니다.
%
% 선택적 매개변수 'checkerBoardTexture'는 (0이 아닌 값으로 설정하면)
% 회전하는 구체에 "지구 표면 텍스처 이미지" 대신 체커보드 패턴 Texture를
% 적용합니다. 이는 알고리즘적 Texture 생성과, 고주파수 경계 등의 이미지
% 품질을 높이는 삼선형 밉맵(trilinear mipmap) 필터링 사용법을 보여 줍니다...
%
% 선택적 매개변수 'doAccumulate'는 누적 버퍼(accumulation buffer)를
% 사용한 추가적인 모션 블러 효과를 보여 줍니다. imagingPipeline 플래그를
% 0으로, doAccumulate를 1로 설정하면 요즘은 deprecated(더 이상 권장되지
% 않음)이고 매우 느린 누적 버퍼 방식을 보여 줍니다. imagingPipeline을 1로,
% doAccumulate를 2로 설정하면 새롭고 빠른 기법을 보여 줍니다. 두 방법은
% 매우 비슷한 코드로 같은 시각적 효과를 내지만, 후자는 최신 하드웨어에서
% 잘 지원되고 훨씬 유연하며 훨씬 빠릅니다.
%
% 선택적 매개변수 'hdr'을 1로 설정하면 시스템 설정이 지원하는 경우
% HDR("High Dynamic Range") 디스플레이 장치에서 표시하도록 창을
% 설정합니다. 시스템 요구 사항과 설정 방법은 "help PsychHDR"을 참고하세요.
%
% OpenGL 사용에 관한 주요 구현 세부 사항:
%
% 스크립트 맨 위에서 InitializeMatlabOpenGL을 호출하면 Matlab-OpenGL
% 툴박스가 초기화되고, Psychtoolbox에서 3D 그래픽스 지원이 활성화되어
% OpenGL 툴박스와 Psychtoolbox가 제대로 연동됩니다.
%
% 이 호출이 끝나면 모든 OpenGL 함수를 C 프로그래밍 언어와 같거나 매우
% 비슷한 호출 문법으로 MATLAB에서 사용할 수 있습니다. OpenGL 상수는 MATLAB에
% 최적화된 형식으로 제공되며, 예를 들어 C 스타일 GL_DEPTH_TEST 대신 첫
% 밑줄을 점으로 바꾼 GL.DEPTH_TEST를 사용합니다.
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
% 툴박스는 OpenGL 명령을 하나 실행할 때마다 오류가 발생했는지 확인합니다.
% 오류가 있으면 오류 메시지를 내고 스크립트를 중단합니다. 코드에 문제가
% 없고 속도를 조금 더 끌어올리려고 이 오류 검사를 끄고 싶다면, 스크립트
% 맨 위에서 InitializeMatlabOpenGL 대신 InitializeMatlabOpenGL(0,0)을
% 호출하면 됩니다. 그러면 자동 오류 검사가 비활성화됩니다. 원한다면
% gluErrorString이나 glGetError 명령으로 코드에서 직접 오류를 검사할 수도
% 있습니다.
%
% 그 외에는 MATLAB용 OpenGL 사용법이 C 프로그래밍 언어용 OpenGL과
% 같습니다. C에서 OpenGL 코드를 작성해 봤다면 MATLAB+PTB로 옮기는 데 전혀
% 노력이 들지 않을 것입니다. OpenGL을 모른다면 시중의 좋은 책을 구하거나
% 인터넷에 있는 많은 OpenGL 튜토리얼 중 하나를 찾아보세요.
%
% OpenGL Red Book은 OpenGL 프로그래밍 입문과 참고서로 아주 좋습니다.
% Release 1.0은 온라인에서 볼 수 있고, 이후 버전은 좋은 서점에서 구입할
% 수 있습니다:
%
% http://www.glprogramming.com/red/
%
% 더 많은 정보와 코드 예제, 튜토리얼, 온라인 문서는 다음에서 확인하세요:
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
% 04-Aug-2015 -- Use modern way to setup imaging pipeline (MK)

if nargin < 1
    multiSample = 0;
end

if isempty(multiSample)
    multiSample = 0;
end

if nargin < 2
    imagingPipeline = [];
end

if isempty(imagingPipeline)
    imagingPipeline = 0;
end

if imagingPipeline > 0
    imagingPipeline = 1;
else
    imagingPipeline = 0;
end

if nargin < 3
    checkerBoardTexture = [];
end

if isempty(checkerBoardTexture)
    checkerBoardTexture = 0;
end

if nargin < 4
    doAccumulate = [];
end

if isempty(doAccumulate)
    doAccumulate = 0;
end

if nargin < 5 || isempty(hdr)
    hdr = 0;
end

% HDR에는 imagingPipeline이 필요합니다:
if hdr
    imagingPipeline = 1;
end

if (doAccumulate >= 2) && (imagingPipeline == 0)
    error('You must set the imagingPipeline flag to 1 if you set doAccumulate to 2!');
end

if (doAccumulate == 1) && (imagingPipeline > 0)
    error('You must set the imagingPipeline flag to 0 if you set doAccumulate to 1!');
end

if doAccumulate == 1
    doAccum = 2;
else
    doAccum = 0;
end

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다. 아니면 중단합니다.
PsychDefaultSetup(1);

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고 mogl OpenGL for
% Matlab 래퍼를 초기화합니다. doAccum == 2로 특별히 설정하면 코드에서
% glAccum() 함수를 사용할 때 OpenGL 누적 버퍼(accumulation buffer) 지원이
% 활성화됩니다.
InitializeMatlabOpenGL([],[],[], doAccum);

if imagingPipeline > 0
  % 가상 framebuffer를 사용하는 최소 구성으로 imaging pipeline을 사용합니다:
  PsychImaging('PrepareConfiguration');
  PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');
  if hdr
    PsychImaging('AddTask', 'General', 'EnableHDR');
  end
end

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
[win , winRect] = PsychImaging('OpenWindow', screenid, 0, [], [], [], 0, multiSample);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 종횡비를 구합니다:
ar=winRect(4)/winRect(3);

% 기본 그리기 색을 노란색 (R,G,B)=(1,1,0)으로 설정합니다. 이 색은
% glEnable(GL.LIGHTING) 호출을 주석 처리해 조명을 끈 경우에만
% 사용됩니다.
glColor3f(1,1,0);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은 Gouraud
% 셰이딩을 사용하는 로컬 Phong 모델입니다. 다각형의 꼭짓점(모서리) 색상은
% Phong 조명 모델로 계산하고, 다각형 내부 영역은 꼭짓점 색상을 선형 보간해
% 채웁니다. Phong 조명 모델은 주변광 반사(방향이 없는 등방성 빛), 확산광
% 반사(광원에 대한 위치는 중요하지만 관찰자 위치는 무관), 정반사(하이라이트를
% 위한 이상적인 거울 반사)를 사용하는 실제 조명의 거친 근사입니다.
%
% 이 모델은 객체 간 관계를 전혀 고려하지 않습니다. (자기)가림,
% (자기)그림자, 객체 사이의 빛 상호 반사 같은 효과는 무시됩니다. 그림자,
% 상호 반사, 전역 조명(global illumination)이 필요하다면 고급 OpenGL
% 렌더링과 셰이딩 기법을 익혀 실시간 그림자·조명 모델을 직접 구현하거나,
% Maya, Blender, Radiance, 3D Studio Max 같은 그래픽 패키지에서 장면의
% 일부를 오프라인으로 계산해야 합니다...
%
% 음영으로 형태를 복원하는(shape from shading) 연구를 하려면 로컬 조명
% 모델과 전역 조명 모델의 차이를 이해하는 것이 매우 중요합니다!!!
glEnable(GL.LIGHTING);

% 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL 구현은 최소
% 8개의 광원(GL.LIGHT0, ..., GL.LIGHT7)을 지원하도록 보장되어 있습니다.
glEnable(GL.LIGHT0);

% 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
glEnable(GL.DEPTH_TEST);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 해당하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라를 잘 근사합니다.
% 3줄의 코드로 할 수 있는 최선의 근사치입니다 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

% 시야각은 시선으로부터 25도입니다. 0.1 거리 단위보다 가깝거나 100 거리
% 단위보다 먼 물체는 잘리고, 종횡비는 모니터 종횡비에 맞춰 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
% 정의합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 점 광원은 위치 (x,y,z) == (1,2,3)에 있습니다...
glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

if hdr
  % HDR 메타데이터를 장면 평균 휘도 100 nits, 최대 휘도 1000 nits로
  % 설정하고, 색 영역(color gamut) 등은 디스플레이 고유 값으로 유지합니다:
  PsychHDR('HDRMetadata', win, 0, 100, 1000);

  % 꼭짓점 색상에 대한 [0; 1] 범위 색상 클램핑을 해제해야 합니다. 그렇지
  % 않으면 광원 세기가 최대 1 nit에 그쳐 어두워집니다:
  glClampColorARB(GL.CLAMP_VERTEX_COLOR_ARB, GL.FALSE);

  glLightfv(GL.LIGHT0,GL.AMBIENT,[ 10 10 10 0 ]);
  glLightfv(GL.LIGHT0,GL.DIFFUSE,[ 100 100 100 0 ]);
  glLightfv(GL.LIGHT0,GL.SPECULAR,[ 1000 1000 1000 0 ]);
end

% 카메라는 3D 위치 (3,3,5)에 있고 위쪽 (0,1,0)을 향하며, 월드 좌표계의
% 원점 (0,0,0)을 주시합니다.
% OpenGL 좌표계는 다음과 같은 오른손 좌표계입니다.
% 기본 원점은 디스플레이 중앙에 있습니다.
% 양의 x축은 수평으로 오른쪽을 가리킵니다.
% 양의 y축은 수직으로 위쪽을 가리킵니다.
% 양의 z축은 디스플레이 화면 표면에 수직으로 관찰자 쪽을 가리킵니다.
gluLookAt(3,3,5,0,0,0,0,1,0);

% 배경 지움색을 'black' (R,G,B,A)=(0,0,0,0)으로 설정합니다:
glClearColor(0,0,0,0);

% 백버퍼를 지웁니다. 올바른 가림 처리를 위해 깊이 버퍼도 함께 정리됩니다.
% 애니메이션 루프처럼 장면을 다시 그릴 때마다 깊이 버퍼를 glClear로
% 지워야 합니다. 그렇지 않으면 가림 처리가 엉뚱하게 깨집니다...
glClear;
    
% 미리 정의된(내장) 객체인 Utah teapot을 0.5 단위 크기로 그립니다.
glutSolidTeapot(0.5);

% z 방향으로 +2 단위 이동합니다:
glTranslatef(0, 0, +2);

% 다음 객체들의 색상(더 정확히는 재질의 빛 반사 특성)을 초록빛으로
% 바꿉니다. 주변광과 확산광 반사 특성만 바꾸며, 정반사 색상은 기본값인
% "white"로 둡니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.0 0.6 0.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 0.0 0.6 0.0 1 ]);

% 반지름 0.25인 속 찬 구를 그립니다
glutSolidSphere(0.25, 100, 100);

% 구의 위치에서 양의 x 방향으로 1.5 단위, z 방향으로 -1 단위 뒤로
% 이동합니다:
glTranslatef(1.5, 0, -1);

% 다음 객체들의 색상(더 정확히는 재질의 빛 반사 특성)을 파란색으로
% 바꿉니다. 주변광과 확산광 반사 특성만 바꾸며, 정반사 색상은 기본값인
% "white"로 둡니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.0 0.0 1.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 0.0 0.0 1.0 1 ]);

% 속 찬 정육면체를 그립니다:
glutSolidCube(0.25);

% 위쪽(양의 y 방향)으로 이동합니다:
glTranslatef(0, 0.125, 0);

% 기준 좌표계(따라서 이 줄 이후에 그려지는 모든 객체)를 현재 x축
% (1,0,0)을 중심으로 -90도 회전합니다:
glRotatef(-90, 1, 0, 0);

% 재질의 빛 반사 특성을 다시 빨간색으로 바꿉니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 1.0 0.0 0.0 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 1.0 0.0 0.0 1 ]);

% 그리고 정육면체 위에 원뿔을 그립니다:
glutSolidCone(0.25, 0.25, 100, 100);

% PTB 창으로의 OpenGL 렌더링을 마칩니다. 이제 Screen의 표준 2D 그리기
% 함수로 돌아가며 OpenGL 오류를 확인합니다.
Screen('EndOpenGL', win);

% 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
Screen('Flip', win);
    
% 키보드 입력을 기다립니다.
KbWait;
% 키보드에서 손을 뗄 때까지 기다립니다:
while KbCheck; end;

% 이제 반지름 1.0인, Texture를 입힌 속 찬 회전 구체를 그립니다.

if ~checkerBoardTexture
    % 구체에 적용할 Texture를 준비합니다. 이미지 파일에서 불러와 만듭니다:
    myimg = imread([PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/earth_512by256.jpg']);
else
    % 일반 체커보드 패턴을 Texture로 적용합니다:
    bv = zeros(16);
    wv = ones(16);
    myimg = double(repmat([bv wv; wv bv],32,32) > 0.5) * 255;
end

% 'MakeTexture'를 호출할 때 enforcepot 플래그를 1로 설정해 이미지로부터
% 2의 거듭제곱 크기 Texture를 만듭니다. GL_TEXTURE_2D Texture(2의 거듭제곱
% Texture)는 OpenGL에서 특히 다루기 쉽습니다. enforcepot 플래그를 사용하면
% Texture 이미지 'myimg'의 너비와 높이가 정확히 2의 거듭제곱이어야 하며,
% 그렇지 않으면 명령이 실패합니다. 이미지 너비와 높이로 허용되는 값은 예를
% 들어 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048이고 일부 고급
% 그래픽 카드에서는 4096픽셀입니다. 예제 이미지는 512×256픽셀입니다...
% Psychtoolbox는 임의 크기의 직각 Texture, 이른바
% GL_TEXTURE_RECTANGLE_2D Texture도 지원합니다. 보통 Screen의 그리기
% 명령에 사용되지만 표준 OpenGL 코드에서는 다루기가 더 어렵습니다...
mytex = Screen('MakeTexture', win, myimg, [], 1, 0);

% PTB Texture에 대한 OpenGL 핸들을 가져옵니다. "일반" OpenGL 코드에서
% Texture를 사용하려면 필요합니다:
[gltex, gltextarget] = Screen('GetOpenGLTexture', win, mytex);

% onscreen 창으로 OpenGL 렌더링을 다시 시작합니다:
Screen('BeginOpenGL', win);

% 이 종류의 Texture에 대해 Texture 매핑을 활성화합니다...
glEnable(gltextarget);

% Texture를 바인딩해 이후의 모든 객체에 적용되게 합니다:
glBindTexture(gltextarget, gltex);

% Texture의 texel 색상 값이 조명 모델로 계산된 색상을 변조하도록 합니다:
glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);

% 경계 처리(clamping)는 주기적으로 반복되게 합니다:
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.REPEAT);
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.REPEAT);

% 축소·확대 필터를 설정합니다. 동작에 매우 중요합니다!
if checkerBoardTexture
    % 체커보드 패턴은 고주파수 경계가 있어 보기 좋게 만들려면 삼선형
    % 필터링이 필요합니다:
    glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR_MIPMAP_LINEAR);

    % 삼선형 필터링에는 밉매핑이 필요합니다 --> 밉맵을 만듭니다:
    if ~isempty(strfind(glGetString(GL.EXTENSIONS), 'GL_EXT_framebuffer_object'))
        % 하드웨어가 모든 깊이 수준을 자동으로 생성하도록 요청합니다:
        glGenerateMipmapEXT(GL.TEXTURE_2D);
    else
        % 자동 밉맵 생성을 위한 하드웨어 지원이 없습니다. "수동으로" 합니다:

        % GLU를 사용해 이미지 해상도의 밉맵 피라미드를 계산하고 그로부터 OpenGL
        % Texture를 만듭니다. glGenerateMipmapEXT에 비해 느립니다:
        r = gluBuild2DMipmaps(gltextarget, GL.LUMINANCE, size(myimg,1), size(myimg,2), GL.LUMINANCE, GL.UNSIGNED_BYTE, uint8(myimg));
        if r>0
            error('gluBuild2DMipmaps failed for some reason.');
        end
    end
else
    % 일반 이미지는 이 데모에서 이중 선형(bilinear) 필터링으로 충분합니다...
    glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR);
end

glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);

% Texture와 객체 조명이 잘 어우러지도록 객체의 기본 "색"을 흰색으로
% 설정합니다:
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 1 1 1 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ 1 1 1 1 ]);

if hdr
  glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ .1 .1 .1 1 ]);
  glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ .4 .4 .4 1 ]);
  glMaterialfv(GL.FRONT_AND_BACK,GL.SPECULAR, [ 1 1 1 1 ]);
  glMaterialfv(GL.FRONT_AND_BACK,GL.SHININESS, 100);
end

% 가상 카메라와 모든 기하 변환을 초기화합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 카메라 위치를 다시 설정합니다(위 참고):
gluLookAt(0,0,5,0,0,0,0,1,0);

% 구체를 quadric 객체로 만듭니다. 단순한 glutSolidSphere 명령은 구체에
% Texture 매핑용 Texture 좌표를 자동으로 지정하지 않기 때문입니다.
% mysphere는 모든 quadric 함수에 넘겨야 하는 핸들입니다:
mysphere = gluNewQuadric;

% quadric 객체의 Texture 좌표 자동 생성을 활성화합니다:
gluQuadricTexture(mysphere, GL.TRUE); 

% 보기 좋도록 객체에 정적인 회전을 적용합니다. 회전하는 지구를 실제
% 우주에서의 방향과 대략 비슷한 방향으로 돌려놓는 것입니다...
% 먼저 x축을 중심으로 -90도 회전합니다...
glRotatef(-90, 1,0,0);

% ...그다음 새로 회전된 y축을 중심으로 18도 회전합니다...
glRotatef(18,0,1,0);

% 이제 작은 애니메이션 루프입니다. 키를 누를 때까지 실행됩니다. 객체를
% 몇 도 회전하고(정확히는 그려질 모든 객체에 회전 변환을 적용하고) 새
% 방향으로 다시 그립니다:
while ~KbCheck
  % 백버퍼와 깊이 버퍼를 지웁니다:
  glClear;

  % 새 z축 (0,0,1)을 중심으로 회전 각도를 0.1도씩 늘립니다:
  glRotatef(0.1, 0, 0, 1);

  % 반지름 0.7인 Texture를 입힌 구체 quadric을 그립니다. OpenGL은 모든 곡면
  % (즉 구체)을 평평한 삼각형으로 근사해야 하므로, 구체를 고도 방향 1000개
  % 조각, 방위 방향 1000개 구역으로 분할하도록 지정합니다. 값이 클수록 더 잘
  % 근사하지만 그리는 데 시간이 더 걸립니다. 세상만사 다 그런 법이죠...
  gluSphere(mysphere, 0.7, 1000, 1000);

  % 다음 줄의 주석을 해제하면 Texture를 입힌 원통을 그릴 수 있습니다:
  % gluCylinder(mysphere, 1.0, 1.0, 1.0, 360, 100);
  
  % PTB 창으로의 OpenGL 렌더링을 마칩니다. 이제 Screen의 표준 2D 그리기
  % 함수로 돌아가며 OpenGL 오류를 확인합니다.
  Screen('EndOpenGL', win);

  % 다음 수직 귀선에 새 영상을 표시합니다:
  Screen('Flip', win);

  % flip 이후 다음 프레임을 그리기 위해 OpenGL 렌더링을 다시 시작합니다...
  Screen('BeginOpenGL', win);

  % 다음 그리기 루프 반복을 준비합니다...
end;

KbReleaseWait;

% 간단한 모션 블러 효과를 보여 줍니다. 한 번은 느린 누적 버퍼로, 한 번은
% 빠른 imaging pipeline 기반 방법으로 구현합니다:
if doAccumulate
    % blurf를 0에서 1 범위로 설정해 흐림 정도를 조절합니다:
    blurf = 0.9;

    % 최신 GPU에서는 빠른 Offscreenwindow/FBO/알파 블렌딩 기반 방법을 씁니다:
    if (doAccumulate == 2) && (imagingPipeline > 0)
        % 예: 파이프라인을 한 번만 설정합니다:
        
        Screen('EndOpenGL', win);
        % 각 이미지를 적절한 multiSample 안티앨리어싱이 켜진 offscreen 창 'wint'에
        % 렌더링합니다:
        wint  = Screen('OpenOffscreenWindow', win, [0 0 0 255], [], [], [], multiSample);
        
        % wint를 multiSample 안티앨리어싱으로 할당했다면, 코드 뒷부분에서 수동
        % multisample-resolve 복사 작업을 해야 합니다. 이를 위해 wint와 형식은
        % 같지만 multiSample이 적용되지 않은 추가 'winres' 창이 필요합니다:
        if multiSample > 0
            % multisample resolve 대상 창 winres를 할당합니다:
            winres  = Screen('OpenOffscreenWindow', win, [0 0 0 255]);
        else
            % 수동 resolve가 필요 없으므로 winres = wint로 둡니다:
            winres = wint;
        end
        
        % 'accum'ulation buffer 역할을 하는 또 다른 offscreen 창을 만듭니다. 픽셀
        % 깊이는 64비트, 즉 색상 채널당 16비트 부동소수점 해상도여서 평균화로
        % 흐림 효과를 만들기에 충분한 수치 정밀도를 가집니다:
        accum = Screen('OpenOffscreenWindow', win, [0 0 0 255], [], 64);

        % 이 accum-ulation 창에 대한 모든 그리기 작업에 알파 블렌딩을 활성화해
        % alpha 값을 선택하여 가중 평균을 조절할 수 있게 합니다:
        Screen('Blendfunction', accum, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
        
        % wint로의 렌더링을 준비합니다:
        Screen('BeginOpenGL', wint);
    else
        % 백버퍼로의 표준 렌더링: wint == win:
        wint = win;
    end
    
    ts = GetSecs;
    fc = 0;

    while ~KbCheck
        % 프레임 카운터를 증가시킵니다:
        fc = fc + 1;

        % 백버퍼와 깊이 버퍼를 지웁니다:
        glClear;

        % 새 z축 (0,0,1)을 중심으로 회전 각도를 1.1도씩 늘립니다:
        glRotatef(1.1, 0, 0, 1);

        % 반지름 0.7인 Texture를 입힌 구체 quadric을 그립니다. OpenGL은 모든 곡면
        % (즉 구체)을 평평한 삼각형으로 근사해야 하므로, 구체를 고도 방향 100개
        % 조각, 방위 방향 100개 구역으로 분할하도록 지정합니다. 값이 클수록 더 잘
        % 근사하지만 그리는 데 시간이 더 걸립니다. 세상만사 다 그런 법이죠...
        gluSphere(mysphere, 0.7, 100, 100);

        % 다음 줄의 주석을 해제하면 Texture를 입힌 원통을 그릴 수 있습니다:
        % gluCylinder(mysphere, 1.0, 1.0, 1.0, 360, 100);

        % 일반적인 누적 버퍼 흐림을 쓸까요?
        if doAccumulate == 1
            % 예, 옛날 방식입니다...
            if fc > 1
                % 누적 버퍼의 새 내용을 다음과 같이 계산합니다:
                % newvalue = blurf * oldvalue + (1-blurf) * currentrenderedimage;
                glAccum(GL.MULT, blurf);
                glAccum(GL.ACCUM, 1-blurf);
            else
                % 첫 프레임에서는 첫 이미지로 누적 버퍼를 초기화합니다:
                glAccum(GL.LOAD, 1);
            end

            % 누적 버퍼에 있는 새 흐린 이미지를 표시할 일반 백버퍼로 다시 복사합니다:
            glAccum(GL.RETURN, 1);

            Screen('EndOpenGL', wint);
        else
            % 새 방식은 위와 같지만 누적 흐림에 DrawTexture와 알파 블렌딩을
            % 사용합니다:
            Screen('EndOpenGL', wint);
            
            % 'wint'에 multiSample이 적용되어 있으면 'CopyWindow' 함수로 winres에
            % 수동 multisample-resolve 작업을 해야 합니다:
            if multiSample > 0
                Screen('CopyWindow', wint, winres);
            end

            if fc > 1
                Screen('DrawTexture', accum, winres, [], [], [], 0, (1-blurf));
            else
                Screen('DrawTexture', accum, winres, [], [], [], 0, 1);
            end

            % 현재 흐린 accum-ulation 버퍼 창을 표시할 onscreen win-dow의
            % framebuffer로 다시 복사합니다:
            Screen('DrawTexture', win, accum, [], [], [], 0);
        end

        % 다음 수직 귀선에 새 영상을 표시합니다:
        Screen('Flip', win);

        % flip 이후 다음 프레임을 그리기 위해 OpenGL 렌더링을 다시 시작합니다...
        Screen('BeginOpenGL', wint);

        % 다음 그리기 루프 반복을 준비합니다...
    end;

    fprintf('Average framerate for motion blur is %f Hz.\n', fc / (GetSecs - ts));
end

% 그리기 루프를 마쳤습니다:

% 구체 객체를 삭제합니다:
gluDeleteQuadric(mysphere);

% Texture 선택을 해제합니다...
glBindTexture(gltextarget, 0);

% ... 그리고 Texture 매핑을 비활성화합니다:
glDisable(gltextarget);

% OpenGL 렌더링을 종료합니다...
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

% 잘 끝났습니다!
return
