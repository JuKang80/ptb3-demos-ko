function VRHMDDemo1(multiSample, fountain, checkerboard, gpumeasure, debugView, doSeparateEyeRender)
% VRHMDDemo1 -- MOGL OpenGL로 VR 헤드셋에 3D 입체 영상을 표시하는 데모입니다.
%
% 이 데모는 Psychtoolbox의 PsychVRHMD() 드라이버를 사용해 가상 현실 헤드 마운트
% 디스플레이(HMD)에 입체 렌더링된 3D 장면을 표시하는 방법을 보여 줍니다. HMD의
% 위치와 방향은 머리 추적(head tracking)으로 추적하고, 추적된 머리 자세(pose)를
% 이용해 관찰자를 3D 장면 속 "Happy teapot land"에 배치합니다. 물론 이 데모는
% 지원되는 HMD 중 하나가 컴퓨터에 연결되어 있어야만 동작합니다.
%
%
% 사용법: VRHMDDemo1([multiSample=4][, fountain=1][, checkerboard=0][, gpumeasure=0][, debugView=0][, doSeparateEyeRender]);
%
% 선택적 인자:
%
% 'multiSample'을 0이 아닌 값으로 설정하면 멀티샘플
% 안티앨리어싱(anti-aliasing)을 활성화합니다. 화질은 좋아지지만 GPU 부하도 커집니다.
%
% 'fountain'을 1로 설정하면 주전자(teapot) 노즐에서 입자 분수(particle fountain)도
% 뿜어냅니다. 더 멋지지만 GPU 부하는 더 높아집니다.
%
% 'checkerboard'를 1로 설정하면 일반 주전자 대신 체커보드 Texture를
% 표시합니다.
%
% 'gpumeasure'를 1로 설정하면 VR 영상의 후처리(post-processing)에 들어간
% GPU 시간을 측정하기 위해 Screen의 내장 함수를 사용합니다. 실제 3D 렌더링은
% 제외되는데, Screen('BeginOpenGL')과 Screen('EndOpenGL') 사이에 쓰는 시간은 측정되지 않기
% 때문입니다. 일부 VR 런타임은 자체 내장 측정 방식과 충돌하므로 gpumeasure에서
% 문제를 겪을 수 있고, 오류나 오류 메시지가 발생할 수 있습니다.
% 예를 들어 2022년 12월 기준 대표적인 문제 주범은 SteamVR OpenXR 런타임으로,
% 콘솔에 OpenGL 오류 메시지가 넘쳐나게 됩니다. 원인은 알려지지 않았고 몇 시간
% 작업으로도 해결하지 못했습니다.
%
% 'debugView'를 1로 설정하면 VR 콘텐츠를 Psychtoolbox 온스크린 창에도
% 표시합니다. 성능에 영향을 줄 수 있습니다!
%
% 'doSeparateEyeRender'를 1로 설정하면 HMD 드라이버가 권장하는 최적화된
% 순서로 눈별 렌더링 패스를 수행하고, 각 렌더링 패스 동안 눈별 카메라 행렬을
% 개별적으로 조회해 머리 추적 예측 정확도를 높입니다. 0으로 설정하면 두 눈의
% 행렬을 동시에 조회하고 최적화되지 않을 수 있는 순서로 렌더링합니다. 후자가
% 조금 더 단순하지만 정확도가 떨어져 움직임 아티팩트(motion artifact)가 추가될 수
% 있습니다. 설정을 생략하면 기저 HMD 드라이버에 최적값을 묻습니다.
% 참고로 최신 VR 런타임 중에서는 doSeparateEyeRender를 1로 설정하는 것을 의미 있게
% 지원하는 런타임이 없습니다. 오래전에 단종된 구형 Oculus Rift DK1/DK2용 원래
% OculusVR v0.5 런타임만이 화질 향상을 위해 이를 지원했습니다. 따라서 최신 시스템에서
% 올바른 설정은 항상 0이며, 기본값으로도 0이 선택됩니다.
%
%
% 아무 키나 누르면 데모가 끝납니다.
%
% 데모가 끝나면 각 프레임에 GPU 처리 시간이 몇 밀리초(msec)나
% 걸렸는지 보여 주는 타이밍 차트를 그립니다. 하지만 버그가 많은 OSX
% 운영체제에서는 이 결과가 종종 틀립니다!
%
% 마우스 왼쪽/오른쪽 = 전체 카메라를 왼쪽/오른쪽으로 이동.
% 마우스 위/아래 = 전체 카메라를 위/아래로 이동.
% 마우스 위/아래 + 왼쪽 마우스 버튼 누름 = 전체 카메라를 앞/뒤로 이동.
% 마우스 왼쪽/오른쪽 + 가운데 또는 오른쪽 버튼 누름: 시선 방향(heading) 변경.
%

% History:
% 10-Sep-2015  mk  Written. Derived from DrawDots3DDemo.m

% 모든 OpenGL 데모에 필요한 GL 데이터 구조체입니다.
global GL; %#ok<GVMIS>

if nargin < 1 || isempty(multiSample)
  multiSample = 4;
end

if nargin < 2 || isempty(fountain)
  fountain = 1;
end

if nargin < 3  || isempty(checkerboard)
  checkerboard = 0;
end

if nargin < 4  || isempty(gpumeasure)
  gpumeasure = 0;
end

if nargin < 5 || isempty(debugView)
  debugView = 0;
end

if debugView
  debugView = 'DebugDisplay';
else
  debugView = '';
end

if nargin < 6 || isempty(doSeparateEyeRender)
  doSeparateEyeRender = [];
end

% 기본 설정입니다.
PsychDefaultSetup(2);

% 표시에 사용할 스크린을 찾습니다.
screenid = max(Screen('Screens'));

try
  % OpenGL 3D 렌더링을 지원하도록 Psychtoolbox를 설정하고, Matlab/Octave용
  % mogl OpenGL 래퍼를 초기화합니다.
  InitializeMatlabOpenGL;

  % HMD를 설정하고, VR 표시용 온스크린 창을 열어 설정합니다.
  PsychImaging('PrepareConfiguration');
  % 벤치마킹용 타임스탬프를 수집하지만, 특별히 정밀하거나 신뢰할 만할 필요는 없습니다.
  hmd = PsychVRHMD('AutoSetupHMD', 'Tracked3DVR', ['NoTimingSupport NoTimestampingSupport' debugView], 0);
  if isempty(hmd)
    fprintf('No VR-HMD available, giving up!\n');
    return;
  end

  [win, winRect] = PsychImaging('OpenWindow', screenid, 0, [], [], [], [], multiSample);

  % 이 HMD의 정보를 조회합니다.
  hmdinfo = PsychVRHMD('GetInfo', hmd);

  % 별도 눈 렌더링 패스를 사용할지 여부를 사용자가 우리에게 맡겼는지
  % 확인합니다.
  if isempty(doSeparateEyeRender)
    % 예: 드라이버에게 별도 패스가 도움이 될지 묻고,
    % 드라이버가 좋다고 하면 사용합니다.
    doSeparateEyeRender = hmdinfo.separateEyePosesSupported;
  end

  if doSeparateEyeRender
    fprintf('Will use separate eye render passes for enhanced quality on this HMD.\n');
  else
    fprintf('Will not use separate eye render passes, because on this HMD they would not be beneficial for quality.\n');
  end

  % 텍스트 크기입니다.
  Screen('TextSize', win, 18);

  % OpenGL 래퍼가 사용할 온스크린 창의 OpenGL 렌더링 컨텍스트를 설정합니다.
  % 이 명령 이후의 모든 OpenGL 명령은 온스크린 창 'win'에
  % 그려집니다.
  Screen('BeginOpenGL', win);

  % 뷰포트(viewport)를 올바르게 설정합니다.
  glViewport(0, 0, RectWidth(winRect), RectHeight(winRect));

  % 기본 그리기 색을 노란색 (R,G,B)=(1,1,0)으로 설정합니다. 이 색은
  % 조명을 끄면(glEnable(GL.LIGHTING) 호출을 주석 처리하면)
  % 사용됩니다.
  glColor3f(1,1,0);

  % OpenGL의 로컬 조명 모델을 설정합니다. OpenGL이 지원하는 조명 모델은
  % Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.

  % 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL
  % 구현은 최소 8개 광원(GL.LIGHT0, ..., GL.LIGHT7)을
  % 지원하도록 보장됩니다.
  glEnable(GL.LIGHT0);

  % 매끄러운 점 그리기를 위한 알파 블렌딩(alpha-blending)을 활성화합니다.
  glEnable(GL.BLEND);
  glBlendFunc(GL.SRC_ALPHA, GL.ONE_MINUS_SRC_ALPHA);

  % HMD에서 최적의 렌더링을 위해 카메라 투영 행렬을 조회해 설정합니다.
  [projMatrix{1}, projMatrix{2}] = PsychVRHMD('GetStaticRenderParameters', hmd);

  % modelview 행렬을 설정합니다. 이것이 가상 카메라의 위치, 방향,
  % 시선 방향을 정의합니다.
  glMatrixMode(GL.MODELVIEW);
  glLoadIdentity;

  % 배경 지우기 색을 '검은색' (R,G,B,A)=(0,0,0,0)으로 설정합니다.
  glClearColor(0,0,0,0);

  % 백버퍼를 지웁니다. 이때 깊이 버퍼(depth-buffer)도 함께 지워져
  % 올바른 가림(occlusion) 처리가 됩니다. 장면을 다시 그릴 때마다(예:
  % 애니메이션 루프에서) 깊이 버퍼를 glClear로 지워야 합니다. 그렇지
  % 않으면 가림 처리가 엉뚱하게 깨집니다...
  glClear;

  % PTB 창에 대한 OpenGL 렌더링을 마칩니다. 이는 Screen의
  % 표준 2D 그리기 함수로 돌아가며 OpenGL 오류를 검사합니다.
  Screen('EndOpenGL', win);

  % 위치가 GPU에서 계산되는 분수 입자의 개수입니다.
  nparticles = 10000;

  % 입자의 지름(픽셀 단위)입니다.
  particleSize = 5;

  % 'StartPosition'은 모든 입자가 출발하는 3D 위치입니다. 주전자의
  % "노즐"에서 입자가 나오는 것처럼 보이도록 해당 위치를
  % 가짜로 지정합니다.
  StartPosition = [1.44, 0.40, 0.0];

  % 시뮬레이션되는 각 입자의 수명입니다. 같은 입자를 계속 재활용하지만
  % 입자가 끝없이 흘러나오는 것처럼 보이도록
  % 선택합니다.
  particlelifetime = 2;

  % "흐름(flow)"의 양: 값이 1이면 연속적인 흐름이 만들어지고,
  % 더 작은 값이면 입자 무리가 뭉텅이로 나옵니다.
  flowfactor = 1;

  % 입자 분수 애니메이션용 버텍스 셰이더(vertex shader)를 불러와 설정합니다.
  shaderpath = [PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/GLSLDemoShaders/ParticleSimple'];
  glsl = LoadGLSLProgramFromFiles(shaderpath,1);

  % 설정할 수 있도록 셰이더를 바인딩합니다.
  glUseProgram(glsl);

  % 분수에 정적인 3D 시작 위치를 지정합니다.
  glUniform3f(glGetUniformLocation(glsl, 'StartPosition'), StartPosition(1), StartPosition(2), StartPosition(3));

  % 수명을 지정합니다.
  glUniform1f(glGetUniformLocation(glsl, 'LifeTime'), particlelifetime);

  % 올바른 궤적을 위한 시뮬레이션 중력 상수 'g'를 지정합니다.
  glUniform1f(glGetUniformLocation(glsl, 'Acceleration'), 1.5);

  % 설정 완료:
  glUseProgram(0);

  % 입자에 무작위 RGB 색을 지정합니다. 셰이더가 이 색을 사용하는 동시에,
  % 수명이 끝나갈 때 입자가 서서히 사라지도록 하는
  % alpha 값도 지정합니다.
  particlecolors = rand(3, nparticles);

  % 입자의 최대 속도입니다.
  maxspeed = 1.25;

  % 축별 속도입니다. 분수가 원하는 방향으로 모양이 잡히도록
  % 값을 선택합니다.
  vxmax = maxspeed;
  vymax = maxspeed;
  vzmax = 0.4 * maxspeed;

  % (vx,vy,vz) 방향으로 무작위 속도를 지정합니다. 주전자에 어울리는
  % 시각적 빔 모양이 되도록 구간을 선택합니다.
  particlesxyzt(1,:) = RandLim([1, nparticles],    0.7, +vxmax);
  particlesxyzt(2,:) = RandLim([1, nparticles],    0.7, +vymax);
  particlesxyzt(3,:) = RandLim([1, nparticles], -vzmax, +vzmax);

  % w 성분(4번째 차원)은 입자의 탄생 시각을 인코딩합니다. 입자가
  % 끊김 없이 흐르는 것처럼 보이도록 가능한 입자 수명 범위 안에서
  % 무작위 탄생 시각을 지정합니다. 음, 어느 정도는요. flowfactor가
  % 입자 흐름의 "뭉침(burstiness)"을 조절합니다. 값이 1이면
  % 연속적인 흐름이 만들어지고, 더 작은 값이면 주전자가 막힌 것처럼
  % 입자가 뭉텅이로 나옵니다.
  particlesxyzt(4,:) = RandLim([1, nparticles], 0.0, particlelifetime * flowfactor);

  % 3D 모드를 수동으로 활성화합니다.
  Screen('BeginOpenGL', win);

  % 입자를 미리 그립니다. 여기서 particlesxyzt는 위치가 아니라
  % 속도를 인코딩합니다. 셰이더가 위치를 속도로 해석하기 때문입니다!
  gld = glGenLists(1);
  glNewList(gld, GL.COMPILE);
  moglDrawDots3D(win, particlesxyzt, particleSize, particlecolors, [], 1);
  glEndList;

  % 조명을 활성화합니다.
  glEnable(GL.LIGHTING);

  % 깊이 테스트(depth test)로 올바른 가림 처리를 활성화합니다.
  glEnable(GL.DEPTH_TEST);

  % 3D 모드를 수동으로 비활성화합니다.
  Screen('EndOpenGL', win);

  if checkerboard
    % 일반 체커보드 패턴을 Texture로 적용합니다.
    bv = zeros(32);
    wv = ones(32);
    myimg = double(repmat([bv wv; wv bv],32,32) > 0.5);
    mytex = Screen('MakeTexture', win, myimg, [], 1);

    % PTB Texture의 OpenGL 핸들을 조회합니다. "일반" OpenGL 코드에서
    % 이 Texture를 사용하려면 필요합니다.
    [gltex, gltextarget] = Screen('GetOpenGLTexture', win, mytex);

    % 다시 온스크린 창에 OpenGL 렌더링을 시작합니다.
    Screen('BeginOpenGL', win);

    % 이 형식의 Texture에 Texture 매핑을 활성화합니다...
    glEnable(gltextarget);

    % Texture를 바인딩해 이후 모든 물체에 적용되게 합니다.
    glBindTexture(gltextarget, gltex);

    % Texture의 texel 색이 조명 모델로 계산한 색을 변조하도록 설정합니다.
    glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.REPLACE);

    % 감싸기(clamping) 동작을 주기적 반복으로 설정합니다.
    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.REPEAT);
    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.REPEAT);

    % 밉맵(mip-mapping)을 활성화하고 밉맵 피라미드를 생성합니다.
    glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR_MIPMAP_LINEAR);
    glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);
    glGenerateMipmapEXT(GL.TEXTURE_2D);

    Screen('EndOpenGL', win);
  end

  telapsed = 0;
  fcount = 1;

  % 명목상 HMD fps 기준으로 최대 1000초 동안 할당합니다.
  fps = Screen('FrameRate', win);
  if fps == 0
    fps = 60;
  end
  gpudur = zeros(1, fps * 1000);
  onset = zeros(1, fps * 1000);

  % 모든 키가 떼어져 있는지 확인합니다.
  KbReleaseWait;

%  Priority(MaxPriority(win));

  globalPos = [0, 0, 3];
  heading = 0;

  [xc, yc] = RectCenter(winRect);
  SetMouse(xc,yc, screenid);
  HideCursor(screenid);
  [xo, yo] = GetMouse(screenid);

  % 이 데모를 멈추는 키는 ESCape 키만 허용합니다.
  RestrictKeysForKbCheck(KbName('ESCAPE'));

  % VBL에 동기화하고 시작 타임스탬프를 얻기 위한 첫 Flip입니다.
  [vbl, onset(fcount)] = Screen('Flip', win);
  tstart = vbl;

  % VR 렌더 루프: 키를 누를 때까지 실행됩니다.
  while ~KbCheck
    % 마우스 이동으로 전역 위치(x,y,z)를 갱신합니다.
    [xm, ym, buttons] = GetMouse(screenid);
    if ~any(buttons)
      % x 이동:
      globalPos(1) = globalPos(1) + 0.005 * (xm - xo);

      % y 이동:
      globalPos(2) = globalPos(2) + 0.005 * (yo - ym);
    else
      if buttons(1)
        % z 이동:
        globalPos(3) = globalPos(3) + 0.005 * (ym - yo);
      end

      if buttons(2)
        % 방향(heading), 즉 시선 방향:
        heading = heading + 0.01 * (xm - xo);
      end
    end

    % 다음 이동 주기를 위해 마우스 커서를 다시 위치시킵니다.
    SetMouse(xc,yc, screenid);
    [xo, yo] = GetMouse(screenid);

    % 관찰자를 장면 속에서 전역적으로 배치하고 회전시키는 변환 행렬을
    % 계산합니다. 이로써 머리 추적에 더해 마우스로 관찰자의 위치와
    % 방향(heading)을 제어할 수 있습니다.
    globalHeadPose = PsychGetPositionYawMatrix(globalPos, heading);

    % 머리 위치와 방향을 추적·예측하고, 각 눈을 렌더링할 modelview
    % 카메라 행렬을 조회합니다. 반환된 카메라 행렬에는 전역 변환을
    % 적용합니다. 여기서는 PsychGetPositionYawMatrix() 헬퍼 함수로 정의한
    % 평행이동 + 회전입니다.
    state = PsychVRHMD('PrepareRender', hmd, globalHeadPose);

    % 선택적으로 GPU에서 렌더 시간 측정을 시작합니다. 'gpumeasure'는 현재
    % GPU + 드라이버 조합이 지원하는 경우 1이 됩니다.
    if gpumeasure
      gpumeasure = Screen('GetWindowInfo', win, 5);
    end

    % 각 눈에 대해 장면을 별도로 렌더링합니다.
    for renderPass = 0:1
      % doSeparateEyeRender = 1은 일부 제조사 HMD에서 빠른 머리 움직임 시
      % 약간 더 나은 화질을 내는 방법을 사용합니다.
      % 다만 성능 비용이 조금 더 들기 때문에, 도움이 되지 않는 HMD에서는
      % 피해야 합니다. 위에서 이 기능이 도움이 될지 아닌지, 즉
      % doSeparateEyeRender 값을 자동으로 정하는 방법을
      % 확인하세요.
      if doSeparateEyeRender
        % 이 렌더 패스에서 어느 눈을 렌더링할지 조회하고, 예측된 눈 위치의
        % eyePose 벡터를 조회해 해당 눈의 뷰를 렌더링할 가상 카메라에
        % 적용합니다. 반환된 pose 벡터는 실제로 추적된 머리 자세, 즉
        % 공간에서의 HMD 위치와 방향을 나타냅니다.
        eye = PsychVRHMD('GetEyePose', hmd, renderPass, globalHeadPose);

        % 렌더링할 'eyeIndex'(왼쪽 또는 오른쪽 눈)를 선택합니다.
        Screen('SelectStereoDrawbuffer', win, eye.eyeIndex);

        % 이 눈의 modelView 행렬을 추출합니다.
        modelView = eye.modelView;
      else
        % 이 모드에서는 렌더링 순서가 중요하지 않으므로, 렌더링할
        % 'view'(왼쪽 또는 오른쪽 눈)가 renderPass와 같습니다.
        Screen('SelectStereoDrawbuffer', win, renderPass);

        % 이 renderPass의 눈에 대한 modelView 행렬을 추출합니다.
        modelView = state.modelView{renderPass + 1};
      end

      % 눈 그리기 주기를 준비하기 위해 3D 모드를 수동으로 다시 활성화합니다.
      Screen('BeginOpenGL', win);

      % 눈별 투영 행렬을 설정합니다. 이는 핀홀 카메라 모델에 해당하는
      % 원근 투영을 정의하며, 인간의 눈과 일반 실제 카메라를
      % 근사하기에 좋은 방법입니다.
      % -- 음, 2줄의 코드로 할 수 있는 최고의 근사치죠 ;-)
      glMatrixMode(GL.PROJECTION);
      glLoadMatrixd(projMatrix{renderPass+1});

      % 이 눈의 뷰 카메라 위치와 방향을 설정합니다.
      glMatrixMode(GL.MODELVIEW);
      glLoadMatrixd(modelView);

      glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

      % 색 버퍼와 깊이 버퍼를 지웁니다.
      glClear;

      if checkerboard
        % 왜곡을 더 잘 보이게 하는 체커보드:
        glBegin(GL.QUADS)
        glColor3f(1,1,1);
        glTexCoord2f(0,0);
        glVertex2f(-1,-1);
        glTexCoord2f(1,0);
        glVertex2f(1,-1);
        glTexCoord2f(1,1);
        glVertex2f(1,1);
        glTexCoord2f(0,1);
        glVertex2f(-1,1);
        glEnd;
      else
        % 약간의 추가 회전을 넣어 봅시다 :-)
        glRotated(10 * telapsed, 0, 1, 0);
        glRotated(5  * telapsed, 1, 0, 0);
      end

      % 크기 1.0의 단단한 주전자를 그립니다.
      glutSolidTeapot(1);

      % 이 그리기 주기의 시뮬레이션 시간을 계산합니다.
      telapsed = (vbl - tstart) * 1;

      if fountain
        % 입자 분수를 그립니다. 셰이더 프로그램 glsl에서
        % 버텍스 셰이더를 사용해 물리 계산을 합니다.
        glUseProgram(glsl);

        % 갱신된 시뮬레이션 시간을 셰이더에 지정합니다.
        glUniform1f(glGetUniformLocation(glsl, 'Time'), telapsed);

        % 입자를 그립니다. 그리기 성능을 높이기 위해 위에서 OpenGL 디스플레이
        % 리스트로 미리 인코딩해 두었습니다.
        glCallList(gld);

        % 셰이딩 그리기 완료:
        glUseProgram(0);
      end

      % 다른 눈으로 전환하거나 Flip하기 전에 3D 모드를 수동으로 비활성화합니다.
      Screen('EndOpenGL', win);

      % 다른 눈의 renderPass에 대해 반복합니다.
    end

    % 머리 위치가 추적되고 있습니까?
    if ~bitand(state.tracked, 2) && ~checkerboard
      % 아니요, 사용자가 카메라 뷰 프러스투스(frustum) 밖에 있습니다. 있는 그대로 알려 줍니다.
      %DrawFormattedText(win, 'Vision based tracking lost\nGet back into the cameras field of view!', 'center', 'center', [1 0 0]);
    end

    % 자극이 준비되었습니다. HMD에 표시합니다. 여기서는 색 버퍼를 지우지
    % 않는데, 다음 반복에서 glClear()로 지우기 때문입니다.
    fcount = fcount + 1;
    [vbl, onset(fcount)] = Screen('Flip', win, [], 1);

    % GPU 시간 측정 결과를 기대하는 중입니까?
    if gpumeasure
        % GPU 부하 측정 결과를 조회합니다.
        % 이 작업은 비동기적이고 논블로킹이므로 폴링해야 하며,
        % 렌더링 파이프라인의 깊이에 따라 처음 호출 시
        % 0인 시간값을 반환할 수 있습니다.
        while 1
            winfo = Screen('GetWindowInfo', win);
            if winfo.GPULastFrameRenderTime > 0
                break;
            end
        end

        % 저장합니다.
        gpudur(fcount) = winfo.GPULastFrameRenderTime;
    end

    % 다음 프레임...
  end

  % 정리:
  fprintf('Exiting display loop...\n');
  RestrictKeysForKbCheck([]);
  Priority(0);
  ShowCursor(screenid);
  sca;

  % 통계입니다.
  fps = fcount / (vbl - tstart);
  gpudur = gpudur(1:fcount);
  fprintf('Average framerate was %f fps. Average GPU rendertime per frame = %f msec.\n', fps, 1000 * mean(gpudur));

  if gpumeasure
      plot(1000 * gpudur);
      title('GPU processing time per frame [msecs]:');
  end

  figure;
  plot(1000 * diff(onset(1:fcount)));
  title('Time delta between presentation of frames [msecs]: ');
catch
  sca;
  psychrethrow(psychlasterror);
end
