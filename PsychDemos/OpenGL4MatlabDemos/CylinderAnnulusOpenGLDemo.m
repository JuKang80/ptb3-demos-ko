function CylinderAnnulusOpenGLDemo(patternType, multiSample)
% CylinderAnnulusOpenGLDemo([patternType=0][, multiSample=0])
%
% 이 데모는 Matlab 스크립트에서 OpenGL 명령을 사용해 2D 이미지를
% 3D 원통 표면에 매핑하는 방법을 보여 줍니다.
%
% 파일 시스템에서 지구 표면 JPEG 이미지를 Matlabs의 imread() 함수로 불러온 뒤,
% Screen('MakeTexture')로 Psychtoolbox Texture로 변환하고, 이 Texture를
% Screen('GetOpenGLTexture')로 표준 OpenGL 호환 Texture로 제공합니다.
% 이 표준 Texture를 표준 OpenGL 명령으로 원통에 적용한 다음,
% 간단한 애니메이션 루프에서 원통을 회전하는 객체로 그립니다.
% --> 회전하는 원통을 보게 됩니다.
%
% 아무 키나 누르면 데모를 중지하고 종료합니다.
%
% 선택적 매개변수 'multiSample'을 사용하면 이를 지원하는 하드웨어에서
% 픽셀당 'multiSample'개의 샘플로 안티앨리어싱된 그리기를 활성화할 수
% 있습니다.
%
% 선택적 매개변수 'patternType'은 (0이 아닌 값으로 설정하면) 회전하는
% 원통에 "지구 표면 텍스처 이미지" 대신 특정 패턴을 적용할 수 있습니다.
% 이는 알고리즘적 텍스처 생성과, 고주파수 경계 등의 이미지 품질을 높이는
% 삼선형 밉맵(trilinear mipmap) 필터링 사용법을 보여 줍니다...
%
% 0 = 지구 표면 JPEG 이미지.
% 1 = 체커보드 패턴.
% 2 = 단순한 수직 고리(annulus) 무늬.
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

% History:
% 09-Aug-2009 -- Derived from MinimalisticOpenGLDemo (MK)

if nargin < 2
    multiSample = [];
end

if nargin < 1
    patternType = [];
end

if isempty(patternType)
    patternType = 0;
end

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL;

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');
[win, winRect] = PsychImaging('OpenWindow', screenid, 0, [], [], [], [], multiSample);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 화면 비율(aspect ratio)을 구합니다:
ar=winRect(4)/winRect(3);

% 기본 그리기 색을 흰색으로 설정합니다. 이는 원통 투영의 기본 색이며,
% 텍스처 패턴에 의해 밝기나 색이 조절(modulate)됩니다:
glColor3f(1,1,1);

% 깊이 테스트(depth test)를 통해 올바른 (자기)가림 처리를 활성화합니다:
glEnable(GL.DEPTH_TEST);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 대응하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라에 대한 좋은 근사입니다.
% 뭐, 3줄의 코드로 할 수 있는 가장 좋은 근사치죠 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

% 시선 방향에서 25도의 시야각(field of view)을 사용합니다. 0.1 거리
% 단위보다 가깝거나 100 거리 단위보다 먼 객체는 잘려 나가 그려지지 않습니다.
% 화면 비율은 모니터의 화면 비율에 맞춰 조정됩니다:
gluPerspective(25, 1/ar, 0.1, 100);

% 모델뷰(modelview) 행렬을 설정합니다. 가상 카메라 또는 가상 프로젝터의
% 위치, 방향, 바라보는 방향을 정의합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 카메라/프로젝터는 3D 위치 (0,0,15)에 있고, 위쪽은 (0,1,0)을 향하며,
% 월드 좌표계의 원점 (0,0,0)을 주시합니다:
%
% OpenGL 좌표계는 다음과 같은 오른손 좌표계입니다:
% 기본 원점은 디스플레이 중앙에 있습니다.
% 양의 x축은 수평으로 오른쪽을 향합니다.
% 양의 y축은 수직으로 위쪽을 향합니다.
% 양의 z축은 디스플레이 화면 표면에 수직이며 관찰자를 향합니다.
gluLookAt(0, 0, 15, 0, 0, 0, 0, 1, 0);

% 배경 지우기 색을 '검정'으로 설정합니다. (R,G,B,A)=(0,0,0,0):
glClearColor(0,0,0,0);

% 백버퍼를 지웁니다. 올바른 가림 처리를 위해 깊이 버퍼(depth buffer)도
% 함께 지워집니다. 장면을 다시 그릴 때마다(예: 애니메이션 루프에서)
% 깊이 버퍼를 glClear로 지워야 합니다. 그렇지 않으면 가림 처리가
% 이상하게 망가집니다...
glClear;

% PTB 창으로의 OpenGL 렌더링을 마칩니다. 이제 Screen의 표준 2D 그리기
% 함수로 전환되고 OpenGL 오류를 확인합니다.
Screen('EndOpenGL', win);

switch (patternType)
    case 0,
        % 구체에 적용할 텍스처를 준비합니다. 이미지 파일에서 불러와 만듭니다:
        myimg = imread([PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/earth_512by256.jpg']);
    case 1,
        % 텍스처로 규칙적인 체커보드 패턴을 적용합니다:
        bv = zeros(16);
        wv = ones(16);
        myimg = double(repmat([bv wv; wv bv],32,32) > 0.5) * 255;
    case 2,
        % 텍스처로 고리(annulus) 패턴을 적용합니다:
        % 전부 흰색으로...
        myimg = ones(1024, 1) * 255;
        % ...단, 원통을 따라 너비 100 텍셀인 수직 띠 하나만은
        % 255 대신 멋진 50% 밝기 값인 128로 칠합니다.
        myimg(1:100, :) = 128;
    otherwise
        sca;
        error('Unknown pattern type!');
end

% 'MakeTexture'를 호출할 때 enforcepot 플래그를 1로 설정하여 이미지에서
% 2의 거듭제곱 크기의 특수 텍스처를 만듭니다. GL_TEXTURE_2D 텍스처
% (== 2의 거듭제곱 텍스처)는 OpenGL에서 특히 다루기 쉽습니다. enforcepot
% 플래그를 사용하는 경우 텍스처 이미지 'myimg'의 너비와 높이가 정확히
% 2의 거듭제곱이어야 합니다. 그렇지 않으면 이 명령이 실패합니다. 허용되는
% 이미지 너비와 높이 값은 예를 들어 1, 2, 4, 8, 16, 32, 64, 128, 256, 512,
% 1024, 2048이며 일부 고급 그래픽 카드에서는 4096픽셀입니다. 예제 이미지의
% 크기는 512 x 256픽셀입니다...
% Psychtoolbox는 임의 크기의 직사각형 텍스처도 지원합니다. 소위
% GL_TEXTURE_RECTANGLE_2D 텍스처입니다. 이런 텍스처는 보통 Screen의 그리기
% 명령에 사용되지만 표준 OpenGL 코드에서는 다루기가 더 어렵습니다...
mytex = Screen('MakeTexture', win, myimg, [], 1);

% PTB 텍스처에 대한 OpenGL 핸들을 가져옵니다. "일반" OpenGL 코드에서
% 텍스처를 사용하려면 이 핸들이 필요합니다:
[gltex, gltextarget] = Screen('GetOpenGLTexture', win, mytex);

% onscreen 창으로의 OpenGL 렌더링을 다시 시작합니다:
Screen('BeginOpenGL', win);

% 이 유형의 텍스처에 대해 텍스처 매핑을 활성화합니다...
glEnable(gltextarget);

% 텍스처를 바인딩하여 이후의 모든 객체에 적용되도록 합니다:
glBindTexture(gltextarget, gltex);

% 텍스처 색상(텍셀 값)이 조명 모델로 계산된 색을 조절하도록 합니다:
glTexEnvfv(GL.TEXTURE_ENV, GL.TEXTURE_ENV_MODE, GL.MODULATE);

% 클램핑 동작은 주기적으로 반복되도록 합니다:
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.REPEAT);
glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.REPEAT);

% 축소(minification)와 확대(magnification) 필터를 설정합니다. 이것은 동작에 꼭 필요합니다!
% 축소 필터로 삼선형 밉맵(trilinear mipmap) 필터링을 사용하므로,
% 고주파수 경계가 있는 패턴에서 앨리어싱 아티팩트가 너무 많이 생기지 않습니다.
glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR_MIPMAP_LINEAR);

% 삼선형 필터링에는 밉매핑이 필요합니다 --> 밉맵을 만듭니다:
if ~isempty(findstr(glGetString(GL.EXTENSIONS), 'GL_EXT_framebuffer_object'))
    % 하드웨어에 모든 깊이 레벨을 자동으로 생성하도록 요청합니다:
    glGenerateMipmapEXT(GL.TEXTURE_2D);
else
    % 빠른 자동 밉맵 생성을 위한 하드웨어 지원이 없습니다. "수동으로" 합니다:

    % GLU를 사용해 이미지 해상도의 밉맵 피라미드를 계산하고
    % 그로부터 OpenGL 텍스처를 만듭니다. glGenerateMipmapEXT에 비해 느립니다:
    r = gluBuild2DMipmaps(gltextarget, GL.LUMINANCE, size(myimg,1), size(myimg,2), GL.LUMINANCE, GL.UNSIGNED_BYTE, uint8(myimg));
    if r>0
        sca;
        error('gluBuild2DMipmaps failed for some reason.');
    end
end

% 확대 필터로 쌍선형(bilinear) 필터링을 사용합니다:
glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);

% 원통을 quadric 객체로 만듭니다. 'mycylinder'는 모든 quadric 함수에
% 전달해야 하는 핸들입니다:
mycylinder = gluNewQuadric;

% quadric 객체에 대한 텍스처 좌표 자동 생성을 활성화합니다:
gluQuadricTexture(mycylinder, GL.TRUE);

% 객체가 보기 좋게 보이도록 정적인 회전을 적용합니다:
glRotatef(0.0, 1,0,0);  % x축을 중심으로 회전합니다.
glRotatef(0.0, 0,1,0);  % y축을 중심으로 회전합니다.

% 이제 작은 애니메이션 루프입니다. 이 루프는 키를 누를 때까지 실행됩니다.
% 객체를 몇 도 회전하고(실제로는 그려질 모든 객체에 회전 변환을 적용하고),
% 새 방향으로 다시 그립니다:
while ~KbCheck
    % 백버퍼와 깊이 버퍼를 지웁니다:
    glClear;

    % z축 (0,0,1)을 중심으로 회전 각도를 0.1도씩 증가시킵니다:
    glRotatef(0.1, 0, 0, 1);

    % 밑면과 윗면의 반지름이 1.0 단위, 높이가 10.0 단위인 텍스처가 입혀진
    % 원통을 그립니다. 원통을 z축을 중심으로 360개의 조각(즉, 1도 해상도)과
    % z축을 따라 1개의 스택으로 나눕니다. 그래픽 하드웨어는 평평한 표면만
    % 렌더링할 수 있으므로, 곡면 원통은 원통을 이루도록 배열된 360개의
    % 직사각형 패널 메시로 근사됩니다. 360보다 세밀하게 분할하면 더 나은
    % 근사를 얻을 수 있지만 그리기 속도가 느려집니다:
    gluCylinder(mycylinder, 1.0, 1.0, 10.0, 360, 1);

    % PTB 창으로의 OpenGL 렌더링을 마칩니다. 이제 Screen의 표준 2D 그리기
    % 함수로 전환되고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 다음 귀선(retrace)에 새 영상을 표시합니다. 특수한 dontclear = 2
    % 플래그는 while 루프 상단에서 어차피 glClear로 백버퍼를 지우므로
    % 'Flip'이 백버퍼를 지우지 않게 합니다:
    Screen('Flip', win, 0, 2);

    % 다음 프레임을 그리기 위해 Flip 이후 OpenGL 렌더링을 다시 시작합니다...
    Screen('BeginOpenGL', win);

    % 다음 그리기 루프 반복을 준비합니다...
end;

% 그리기 루프가 끝났습니다. 종료 작업을 합니다...

% 원통 객체를 삭제합니다:
gluDeleteQuadric(mycylinder);

% 텍스처 선택을 해제합니다...
glBindTexture(gltextarget, 0);

% ...그리고 텍스처 매핑을 비활성화합니다:
glDisable(gltextarget);

% OpenGL 렌더링을 종료합니다...
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

% 잘 끝났습니다!
return;
