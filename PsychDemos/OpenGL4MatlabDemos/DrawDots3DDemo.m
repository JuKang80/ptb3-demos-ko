function DrawDots3DDemo(stereoMode, multiSample)
% DrawDots3DDemo -- 빠른 3D 점 그리기 방법을 보여 줍니다.
%
% 사용법: DrawDots3DDemo([stereoMode=0][, multiSample=0]);
%
% 이 데모는 OpenGL 3D 모드에서 moglDrawDots3D() 함수로 3D 점을 그리는
% 방법을 보여 줍니다. 이 함수는 일반 2D 모드에서 2D 점을 그리는
% Screen('DrawDots')와 대부분 동등합니다.
%
% 첫 번째 하위 데모는 Diederick Niehorster가 기여한 특별한 샘플링 절차
% CreateUniformDotsIn3DFrustum()를 사용해, 균일하게 샘플링된 무작위 3D 점으로
% 3D 장면 전체를 채웁니다.
%
% 두 번째 하위 데모는 최신 GPU의 GLSL 버텍스 셰이더를 사용해 복잡한 3D 점
% 필드를 빠르게 그리는 방법을 보여 줍니다. 조명이 잘 들어간 천천히 회전하는
% "Utah Teapot"이 보입니다. 주전자 아래에는 OpenGL 조명을 받으며 위치가
% CPU의 MATLAB/Octave에서 계산되는 100개의 3D 점으로 된 소박한 "반짝이는
% 불"이 있습니다. 주전자는 노즐에서 다채로운 입자 분수도 내뿜습니다. 이
% 분수는 10000개의 입자로 이루어지며, 입자 궤적은 GLSL 버텍스 셰이더를
% 사용해 GPU에서 계산합니다. GPU가 셰이더를 지원하지 않으면 이 하위 데모가
% 마법 같은 분수를 보여 주지 못해 꽤 지루할 수 있습니다.
%
% 세 번째 하위 데모는 속도 겨루기입니다. 데모 2와 같은 분수를 최대한
% 빠르게 그리며, 디스플레이 갱신을 수직 귀선(VBL)에 동기화하는 기능은
% 끕니다. 분수를 20초 동안 세 번 그립니다. 먼저 순수 MATLAB으로 계산한
% 궤적으로, 다음은 데모 2와 같은 셰이더로, 마지막은 같은 셰이더에 OpenGL
% 디스플레이 리스트를 추가로 적용해 모든 데이터를 GPU의 빠른 VRAM에
% 저장함으로써 한 번 더 속도를 높입니다. 세 번의 벤치마크가 끝나면 데모를
% 마치고 세 방법의 평균 다시 그리기 속도를 출력합니다. 최신 그래픽 카드를
% 갖춘 최신 시스템이라면 GPU+VRAM, GPU, MATLAB/CPU 순으로 꽤 큰 속도 향상을
% 확인할 수 있을 것입니다.
%
% 네 번째 하위 데모는 관찰자에게 다가오면서 퍼지는 입자 분수를 만들어
% "워프 비행(warp-flight)"을 시뮬레이션합니다.
%
%
% 참고로 좋은 3D 스테레오 장비나 최소한 적청 안경(anaglyph glasses)이
% 있다면 스테레오 표시 옵션도 사용해 보세요. 예를 들어 red-blue anaglyph에는
% stereoMode == 8을 사용합니다.
%
% ESCape 키를 누르면 데모가 계속 진행되어 다음 하위 데모로 넘어갑니다.
% 일부 데모에서는 마우스 클릭으로 일시정지되고, 다시 클릭하면 이어집니다.
%
% 선택적 매개변수:
%
% 'stereoMode'를 0이 아닌 값으로 설정하면 'stereoMode' 플래그에 지정된
% 방식으로 최소한 두 번째 데모를 양안 스테레오 표시 모드로 렌더링합니다.
% 사용 가능한 모드는 ImagingStereoDemo를 참고하세요.
%
% 'multiSample'을 0이 아닌 값으로 설정하면 멀티샘플 안티앨리어싱을
% 활성화합니다. 다만 부드럽게 처리된 3D 점에서는 대체로 결과가 좋지
% 않습니다.
%

% History:
% 03/01/2009  mk  Written.

% 모든 OpenGL 데모에 필요한 GL 데이터 구조체:
global GL;

if nargin < 2
    multiSample = 0;
end

if isempty(multiSample)
    multiSample = 0;
end

if nargin < 1
    stereoMode = [];
end

if isempty(stereoMode)
    stereoMode = 0;
end

if stereoMode
    stereoViews = 1;
else
    stereoViews = 0;
end

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% KbCheck가 ESCAPE 키만 확인하도록 제한합니다:
KbName('UnifyKeynames');
RestrictKeysForKbCheck(KbName('ESCAPE'));

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));
if ismember(stereoMode, [4,5]) && IsWin
	screenid = 0;
end

try
    % OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고 mogl OpenGL for
    % Matlab 래퍼를 초기화합니다:
    InitializeMatlabOpenGL;

    PsychImaging('PrepareConfiguration');

    % 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
    [win, winRect] = PsychImaging('OpenWindow', screenid, 0, [], [], [], stereoMode, multiSample);

    if ismember(stereoMode, [6,7,8,9])
        SetAnaglyphStereoParameters('FullColorAnaglyphMode', win);
    end

    Screen('TextSize', win, 18);

    % OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
    % 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
    % 그려집니다:
    Screen('BeginOpenGL', win);

    % 화면의 종횡비를 구합니다:
    ar=RectHeight(winRect) / RectWidth(winRect);

	% 뷰포트를 올바르게 설정합니다:
	glViewport(0, 0, RectWidth(winRect), RectHeight(winRect));
	
    % 기본 그리기 색을 노란색 (R,G,B)=(1,1,0)으로 설정합니다. 이 색은
    % glEnable(GL.LIGHTING) 호출을 주석 처리해 조명을 끈 경우에만
    % 사용됩니다.
    glColor3f(1,1,0);

    % OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은 Gouraud
    % 셰이딩을 사용하는 로컬 Phong 모델입니다.

    % 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL 구현은 최소
    % 8개의 광원(GL.LIGHT0, ..., GL.LIGHT7)을 지원하도록 보장되어 있습니다.
    glEnable(GL.LIGHT0);

    % 부드러운 점 그리기를 위해 알파 블렌딩을 활성화합니다:
    glEnable(GL.BLEND);
    glBlendFunc(GL.SRC_ALPHA, GL.ONE_MINUS_SRC_ALPHA);

    % 투영 행렬을 설정합니다. 핀홀 카메라 모델에 해당하는 원근 투영을
    % 정의하며, 이는 사람 눈과 일반적인 실제 카메라를 잘 근사합니다.
    % 3줄의 코드로 할 수 있는 최선의 근사치입니다 ;-)
    glMatrixMode(GL.PROJECTION);
    glLoadIdentity;

    % 시야각은 시선으로부터 25도입니다. 0.1 거리 단위보다 가깝거나 100 거리
    % 단위보다 먼 물체는 잘리고, 종횡비는 모니터 종횡비에 맞춰 조정됩니다:
    gluPerspective(25, 1/ar, 0.1, 100);

    % 모델뷰 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
    % 정의합니다:
    glMatrixMode(GL.MODELVIEW);
    glLoadIdentity;

    % 점 광원은 위치 (x,y,z) == (1,2,3)에 있습니다...
    glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

    % 카메라는 3D 위치 (3,3,5)에 있고 위쪽 (0,1,0)을 향하며, 월드 좌표계의
    % 원점 (0,0,0)을 주시합니다.
    % OpenGL 좌표계는 다음과 같은 오른손 좌표계입니다.
    % 기본 원점은 디스플레이 중앙에 있습니다.
    % 양의 x축은 수평으로 오른쪽을 가리킵니다.
    % 양의 y축은 수직으로 위쪽을 가리킵니다.
    % 양의 z축은 디스플레이 화면 표면에 수직으로 관찰자 쪽을 가리킵니다.
    gluLookAt(0,0,10,0,0,0,0,1,0);

    % 배경 지움색을 'black' (R,G,B,A)=(0,0,0,0)으로 설정합니다:
    glClearColor(0,0,0,0);

    % 백버퍼를 지웁니다. 올바른 가림 처리를 위해 깊이 버퍼도 함께 정리됩니다.
    % 애니메이션 루프처럼 장면을 다시 그릴 때마다 깊이 버퍼를 glClear로
    % 지워야 합니다. 그렇지 않으면 가림 처리가 엉뚱하게 깨집니다...
    glClear;

    % PTB 창으로의 OpenGL 렌더링을 마칩니다. 이제 Screen의 표준 2D 그리기
    % 함수로 돌아가며 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    KbReleaseWait;
    DrawFormattedText(win, 'Now for a ugly demo of CPU based drawing of a uniform random dot field.\nPress ESCape key to continue and to finish a subdemo.', 'center', 'center', [255 255 0]);
    Screen('Flip', win);
    KbStrokeWait;

    % 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
    Screen('Flip', win);

    ndots = 1000;

    % 첫 번째 버전은 깊이 버퍼를 통한 가림(occlusion) 검사와 조명을 사용하지
    % 않습니다. 코드를 단순하게 하려고 2D와 3D 모드를 자동으로 전환합니다:

    % 3D 점 애니메이션 루프: 키를 누를 때까지 실행됩니다:
    while ~KbCheck
        % 보기 프러스투스(frustum) 안에 3D 점을 무작위로 분포시킵니다:
        [x,y,z] = CreateUniformDotsIn3DFrustum(ndots, 25, 1/ar, 0.1, 100);

        % 점을 빠르게 그립니다. 공통 점 지름은 10픽셀이고 공통 색상은
        % 노란색입니다. 위의 무작위 변환이 제대로 적용되도록 점의 중심(즉 위치
        % (0,0,0))을 위치 (0,0,10)으로 옮깁니다:
        moglDrawDots3D(win, [x ; y; z], 10, [255 255 0 255], [0, 0, 10], 1, []);

        % 화면에 표시합니다:
        Screen('Flip', win, 0, 0);

        % 마우스 버튼을 누르면 애니메이션이 일시정지됩니다:
        [x,y,buttons] = GetMouse;
        if any(buttons)
            % 그리고 계속하려면 마우스 한 번 클릭을 기다립니다:
            GetClicks;
        end
    end

    % 이 GPU는 셰이더를 지원할까요?
    extensions = glGetString(GL.EXTENSIONS);
    if isempty(findstr(extensions, 'GL_ARB_shading_language')) || isempty(findstr(extensions, 'GL_ARB_shader_objects')) || isempty(findstr(extensions, 'GL_ARB_vertex_shader'))
        % 음, 셰이딩을 지원하지 않습니다.
        shadingavail = 0;
    else
        % 이 아래의 셰이더 기능을 사용합니다...
        shadingavail = 1;
    end;

    KbReleaseWait;
    if shadingavail
        DrawFormattedText(win, 'Now for a beautiful demo of GPU based shading.\nPress ESCape key to continue and to finish a subdemo.', 'center', 'center', [255 255 0]);
    else
        DrawFormattedText(win, 'Now for another demo of CPU based drawing.\nPress ESCape key to continue and to finish a subdemo.\n\nUnfortunately your GPU does not support vertex shading\nso all following stuff will be pretty boring.', 'center', 'center', [255 255 0]);
    end

    Screen('Flip', win);
    KbStrokeWait;

    % 두 번째 버전은 깊이 버퍼를 통한 가림 검사와 조명을 사용합니다. 효율을
    % 높이려고 2D와 3D 모드를 수동으로 전환합니다. 주전자 주위에 진짜 3D
    % 점 구름(point-cloud)을 만들고, 주전자에서 뿜어져 나오는 버텍스 셰이딩
    % 입자 분수도 만듭니다:

    % CPU의 MATLAB에서 위치를 계산하는 무작위 점의 수:
    ndots = 100;

    % GPU에서 위치를 계산하는 분수 입자의 수:
    nparticles = 10000;

    % 입자 지름(픽셀):
    particleSize = 5;

    % 'StartPosition'은 모든 입자가 출발하는 3D 위치입니다. 입자가 주전자의
    % "노즐"에서 나오는 것처럼 보이도록 그럴듯한 위치로 맞춘 값입니다:
    StartPosition = [1.44, 0.40, 0];

    % 시뮬레이션하는 각 입자의 수명입니다. 같은 입자를 계속 재활용하지만
    % 입자가 무한히 흐르는 것처럼 보이도록 선택했습니다:
    particlelifetime = 2;

    % "흐름"의 양: 값이 1이면 연속적인 흐름이 되고, 값이 작을수록 입자가
    % 뭉텅이로 나옵니다:
    flowfactor = 1;

    if shadingavail
        % 입자 분수 애니메이션용 버텍스 셰이더를 불러와 설정합니다:
        shaderpath = [PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/GLSLDemoShaders/ParticleSimple'];
        glsl = LoadGLSLProgramFromFiles(shaderpath,1);

        % 셰이더를 설정할 수 있도록 바인딩합니다:
        glUseProgram(glsl);

        % 분수에 정적인 3D 시작 위치를 지정합니다:
        glUniform3f(glGetUniformLocation(glsl, 'StartPosition'), StartPosition(1), StartPosition(2), StartPosition(3));

        % 수명을 지정합니다:
        glUniform1f(glGetUniformLocation(glsl, 'LifeTime'), particlelifetime);

        % 올바른 궤적을 위해 시뮬레이션 중력 상수 'g'를 지정합니다:
        glUniform1f(glGetUniformLocation(glsl, 'Acceleration'), 1.5);

        % 설정을 마쳤습니다:
        glUseProgram(0);
    end

    if ~ismember(stereoMode, [6,7,8,9])
        % 입자에 무작위 RGB 색상을 지정합니다. 셰이더가 이 색상을 사용하고,
        % 수명이 끝날 때 입자가 "사라지듯 흐려지도록" alpha 값도 지정합니다:
        particlecolors = rand(3, nparticles);
    else
        particlecolors = ones(3, nparticles) * 0.8;
    end
    
    % 입자의 최대 속도:
    maxspeed = 1.25;

    % 성분별 속도: 분수가 원하는 방향으로 나오도록 값을 선택합니다:
    vxmax = maxspeed;
    vymax = maxspeed;
    vzmax = 0.4 * maxspeed;

    % (vx,vy,vz) 방향의 무작위 속도를 지정합니다. 주전자에서 보기 좋은
    % 모양으로 빔이 뻗도록 구간을 선택했습니다:
    particlesxyzt(1,:) = RandLim([1, nparticles],    0.7, +vxmax);
    particlesxyzt(2,:) = RandLim([1, nparticles],    0.7, +vymax);
    particlesxyzt(3,:) = RandLim([1, nparticles], -vzmax, +vzmax);

    % w 성분(4차원)은 입자의 탄생 시각을 나타냅니다. 입자 수명 범위 안에서
    % 무작위 탄생 시각을 지정해 연속적인 입자 흐름을 만듭니다. 뭐, 그런
    % 셈이죠. flowfactor는 입자 흐름의 "뭉침" 정도를 조절합니다. 값이 1이면
    % 연속적인 흐름이 되고, 값이 작을수록 주전자가 막힌 것처럼 입자가
    % 뭉텅이로 나옵니다:
    particlesxyzt(4,:) = RandLim([1, nparticles], 0.0, particlelifetime * flowfactor);

    % 한 프레임의 지속 시간을 구합니다:
    ifi = Screen('GetFlipInterval', win);

    % VBL에 동기화하고 시작 타임스탬프를 얻기 위해 초기 flip을 수행합니다:
    vbl = Screen('Flip', win);
    tstart = vbl;
    telapsed = 0;

    % 3D 모드를 수동으로 활성화합니다:
    Screen('BeginOpenGL', win);

    % 조명을 활성화합니다:
    glEnable(GL.LIGHTING);

    % 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
    glEnable(GL.DEPTH_TEST);

    % 광원 위치를 설정합니다:
    glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

    % 3D 모드를 수동으로 비활성화합니다.
    Screen('EndOpenGL', win);

    % 첫 프레임에서는 빈 점 배열 'xyz'로 시작합니다:
    xyz = [];

    % 3D 점 애니메이션 루프: 키를 누를 때까지 실행됩니다:
    while ~KbCheck
        % 스테레오 표시 모드에서는 양쪽 눈에 대해 장면을 렌더링합니다:
        for view = 0:stereoViews
            % 렌더링할 'view'(왼쪽 또는 오른쪽 눈)를 선택합니다:
            Screen('SelectStereoDrawbuffer', win, view);

            % 눈 그리기 주기를 준비하기 위해 3D 모드를 수동으로 다시 활성화합니다:
            Screen('BeginOpenGL', win);

            % 이 눈의 'view'에 맞게 카메라를 설정합니다:
            glMatrixMode(GL.MODELVIEW);
            glLoadIdentity;

            % 이 부분은 조금 임시방편입니다. 제대로 된 해법은 moglStereoProjection의
            % 도움말을 참고하세요:
            gluLookAt(-0.4 + view * 0.8 , 0, 10, 0, 0, 0, 0, 1, 0);

            % 색상 버퍼와 깊이 버퍼를 지웁니다:
            glClear;

            % 약간의 추가 회전을 넣어 봅니다 :-)
            glRotated(10 * telapsed, 0, 1, 0);
            glRotated(5  * telapsed, 1, 0, 0);

            % 크기 1.0인 속 찬 주전자를 그립니다:
            glutSolidTeapot(1.0);

            % 점을 그리려면 광원 위치를 다시 지정해야 하지만, 주전자 같은 다른
            % 객체에는 적용되면 안 됩니다. 따라서 먼저 현재 조명 설정을
            % 백업합니다...
            glPushAttrib(GL.LIGHTING_BIT);

            % ... 그다음 새 광원 위치를 설정합니다 ...
            glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

            % 무작위 점 구름의 점을 빠르게 그립니다. 공통 점 지름은 5픽셀이고
            % 점 스무딩이 켜져 있지만, 이번에는 점 색상을 전혀 지정하지 않습니다.
            % 이렇게 하면 색상을 OpenGL의 조명 계산이 결정합니다:
            moglDrawDots3D(win, xyz, 5, [], [], 1);

            % 이 그리기 주기의 시뮬레이션 시간을 계산합니다:
            telapsed = vbl - tstart;

            if shadingavail
                % 입자 분수를 그립니다. 셰이더 프로그램 glsl의 버텍스 셰이더로
                % 물리 계산을 수행합니다:
                glUseProgram(glsl);

                % 갱신된 시뮬레이션 시간을 셰이더에 전달합니다:
                glUniform1f(glGetUniformLocation(glsl, 'Time'), telapsed);

                % 입자를 그립니다. 여기서 particlesxyzt는 위치가 아니라 속도
                % 벡터를 담고 있습니다. 셰이더가 위치 값을 속도로 해석하기
                % 때문입니다!
                moglDrawDots3D(win, particlesxyzt, particleSize, particlecolors, [], 1);

                % 셰이더 그리기를 마쳤습니다:
                glUseProgram(0);
            end

            % ... 백업해 둔 이전 조명 설정을 복원합니다 ...
            glPopAttrib;

            % Screen('Flip')을 호출하기 전에 3D 모드를 수동으로 비활성화합니다!
            Screen('EndOpenGL', win);

            % 스테레오 표시 모드라면 다른 눈의 view에 대해서도 반복합니다...
        end

        % 모든 그래픽 작업의 끝(flip까지)을 표시합니다. GPU가 작업을 최적화할
        % 수 있게 합니다:
        Screen('DrawingFinished', win, 2);

        % 다음 프레임을 위해 정육면체 안에 3D 점을 균일하게 무작위
        % 분포시킵니다. Screen('DrawingFinished') 명령 뒤에서 계산하므로, GPU가
        % 점 구름 등을 그리는 동안 MATLAB이 이 무작위 값들을 계산할 수 있습니다.
        % --> 병렬화로 속도 향상을 기대할 수 있습니다.
        xyz = [RandLim([1,ndots], -1, 1) ; RandLim([1,ndots], -1, -0.7) ; RandLim([1,ndots], -1, 1)];

        % 화면에 표시합니다. 어차피 다음 반복에서 glClear() 호출로 지워지므로
        % 여기서는 색상 버퍼를 지우지 않습니다:
        vbl = Screen('Flip', win, vbl + 0.5 * ifi, 2);

        % 마우스 버튼을 누르면 애니메이션이 일시정지됩니다:
        [x,y,buttons] = GetMouse;
        if any(buttons)
            % 계속하려면 마우스 한 번 클릭을 기다립니다:
            GetClicks;
        end
    end

    % 이제 여러 전략의 속도를 비교하는 벤치마크를 실행합니다...

    KbReleaseWait;
    Screen('Flip', win);

    if shadingavail
        maxrendermode = 2;
    else
        maxrendermode = 0;
    end

    for rendermode=0:maxrendermode
        switch(rendermode)
            case 0,
                msgtxt = 'Testing now Matlab + CPU animation.';
            case 1,
                msgtxt = 'Testing now vertex shader GPU animation.';
            case 2
                msgtxt = 'Testing now optimized vertex shader GPU animation by use of display lists.';
        end

        DrawFormattedText(win, [msgtxt '\nMax test duration will be 20 seconds.\nPress ESCape key to continue and to finish a subdemo.'], 'center', 'center', [255 255 0]);
        Screen('Flip', win);
        KbStrokeWait;

        % VBL에 동기화하고 시작 타임스탬프를 얻기 위해 초기 flip을 수행합니다:
        vbl = Screen('Flip', win);
        tstart = vbl;
        fc = 0;

        Screen('BeginOpenGL', win);
        glDisable(GL.LIGHTING);

        if rendermode == 2
            % 입자를 미리 그립니다. 여기서 particlesxyzt는 위치가 아니라 속도를
            % 담고 있습니다. 셰이더가 위치 값을 속도로 해석하기 때문입니다!
            gld = glGenLists(1);
            glNewList(gld, GL.COMPILE);
            moglDrawDots3D(win, particlesxyzt, particleSize, particlecolors, -StartPosition, 1);
            glEndList;
        end

        Screen('EndOpenGL', win);

        % 재미 삼아 순수 MATLAB + CPU 기반 해법과 두 가지 GPU 접근법을
        % 겨루게 해 봅니다.
        % 3D 점 애니메이션 루프: 키를 누르거나 20초가 지날 때까지 실행됩니다.
        while ~KbCheck && (vbl - tstart < 20)
            % 눈 그리기 주기를 준비하기 위해 3D 모드를 수동으로 다시 활성화합니다:
            Screen('BeginOpenGL', win);

            % 색상 버퍼와 깊이 버퍼를 지웁니다:
            glClear;

            % 이 그리기 주기의 시뮬레이션 시간을 계산합니다:
            telapsed = vbl - tstart;

            if rendermode > 0
                % 입자 분수를 그립니다. 셰이더 프로그램 glsl의 버텍스 셰이더로
                % 물리 계산을 수행합니다:
                glUseProgram(glsl);

                % 갱신된 시뮬레이션 시간을 셰이더에 전달합니다:
                glUniform1f(glGetUniformLocation(glsl, 'Time'), telapsed);

                if rendermode == 1
                    % 입자를 그립니다. 여기서 particlesxyzt는 위치가 아니라
                    % 속도를 담고 있습니다. 셰이더가 위치 값을 속도로 해석하기
                    % 때문입니다!
                    moglDrawDots3D(win, particlesxyzt, particleSize, particlecolors, -StartPosition, 1);
                else
                    % 입자를 그리되 직접 호출 대신 디스플레이 리스트를 사용합니다
                    glCallList(gld);
                end

                % 셰이더 그리기를 마쳤습니다:
                glUseProgram(0);
            else
                % MATLAB에서 직접 계산합니다:
                t = max( (telapsed - particlesxyzt(4,:)) , repmat(0.0, 1, nparticles) );
                t = mod(t, particlelifetime);

                Acceleration = 1.5;
                vpositions(1:3,:) = (particlesxyzt(1:3,:) .* repmat(t, 3, 1));
                vpositions(2,:)   = vpositions(2,:) - (Acceleration * (t.^2));

                particlecolors(4,:) = 1.0 - (t / particlelifetime);

                moglDrawDots3D(win, vpositions, particleSize, particlecolors, [], 1);
            end

            % Screen('Flip')을 호출하기 전에 3D 모드를 수동으로 비활성화합니다!
            Screen('EndOpenGL', win);

            % 화면에 표시합니다. 어차피 다음 반복에서 glClear() 호출로 지워지므로
            % 여기서는 색상 버퍼를 지우지 않습니다. 벤치마크이므로 VBL에
            % 동기화하지 않고 최대한 빨리 화면을 바꿉니다:
            Screen('Flip', win, [], 2, 2);

            % 시뮬레이션을 계속하기 위해 가짜 vbl 타임스탬프가 필요합니다:
            vbl = GetSecs;

            % 그린 프레임 수:
            fc = fc + 1;
        end

        tend = Screen('Flip', win);
        avgfps = fc / (tend - tstart);

        switch(rendermode)
            case 0,
                msgtxt = 'Matlab + CPU';
            case 1,
                msgtxt = 'Shader + GPU';
            case 2
                msgtxt = 'Shader + GPU + VRAM Display lists';
        end

        fprintf('Average framerate FPS for rendermode %i [%s] is: %f Hz.\n', rendermode, msgtxt, avgfps);
        if rendermode == 2
            glDeleteLists(gld,1);
        end

        % 다른 renderMode에 대해서도 벤치마크를 반복합니다:
    end

    % 마지막 데모: 워프 드라이브!
    KbReleaseWait;

    % 입자 흐름의 StartPosition을 "원점 뒤"로 다시 지정합니다:
    StartPosition = [0, 0, -60];

    if shadingavail
        % 입자 분수 애니메이션용 버텍스 셰이더를 설정합니다:

        % 셰이더를 설정할 수 있도록 바인딩합니다:
        glUseProgram(glsl);

        % 분수에 정적인 3D 시작 위치를 지정합니다:
        glUniform3f(glGetUniformLocation(glsl, 'StartPosition'), StartPosition(1), StartPosition(2), StartPosition(3));

        % 수명을 지정합니다. 별바다 시뮬레이션을 위해 10배 늘립니다...
        glUniform1f(glGetUniformLocation(glsl, 'LifeTime'), 10 * particlelifetime);
        particlesxyzt(4,:) = 10 * particlesxyzt(4,:);

        % 시뮬레이션 중력을 지정하지 않고 0으로 두어 우주에서는 중력이
        % 작용하지 않게 합니다:
        glUniform1f(glGetUniformLocation(glsl, 'Acceleration'), 0.0);

        % 설정을 마쳤습니다:
        glUseProgram(0);
    end

    % (vx,vy,vz) 방향의 무작위 속도를 다시 지정합니다. 워프 비행에 보기
    % 좋은 빔 모양이 되도록 구간을 선택했습니다:
    maxspeed = 1;
    particlesxyzt(1,:) = RandLim([1, nparticles],  -maxspeed, +maxspeed);
    particlesxyzt(2,:) = RandLim([1, nparticles],  -maxspeed, +maxspeed);
    particlesxyzt(3,:) = RandLim([1, nparticles],          0, 5 * maxspeed);
    particlesxyzt(3,:) = 5 * maxspeed;
    
    % VBL에 동기화하고 시작 타임스탬프를 얻기 위해 초기 flip을 수행합니다:
    vbl = Screen('Flip', win);
    tstart = vbl;
    telapsed = 0;

    % 3D 모드를 수동으로 활성화합니다:
    Screen('BeginOpenGL', win);

    % 조명을 활성화합니다:
    glEnable(GL.LIGHTING);

    % 깊이 테스트(depth test)를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
    glEnable(GL.DEPTH_TEST);

    % 광원 위치를 설정합니다:
    glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

    % 3D 모드를 수동으로 비활성화합니다.
    Screen('EndOpenGL', win);

    % 3D 점 애니메이션 루프: 키를 누를 때까지 실행됩니다:
    while ~KbCheck
        % 스테레오 표시 모드에서는 양쪽 눈에 대해 장면을 렌더링합니다:
        for view = 0:stereoViews
            % 렌더링할 'view'(왼쪽 또는 오른쪽 눈)를 선택합니다:
            Screen('SelectStereoDrawbuffer', win, view);

            % 눈 그리기 주기를 준비하기 위해 3D 모드를 수동으로 다시 활성화합니다:
            Screen('BeginOpenGL', win);

            % 이 눈의 'view'에 맞게 카메라를 설정합니다:
            glMatrixMode(GL.MODELVIEW);
            glLoadIdentity;

            % 이 부분은 조금 임시방편입니다. 제대로 된 해법은 moglStereoProjection의
            % 도움말을 참고하세요:
            gluLookAt(-0.4 + view * 0.8 , 0, 10, 0, 0, 0, 0, 1, 0);

            % 색상 버퍼와 깊이 버퍼를 지웁니다:
            glClear;

            % 약간의 추가 회전을 넣어 봅니다 :-)
            glRotated(5 * telapsed, 0, 0, 1);

            % 점을 그리려면 광원 위치를 다시 지정해야 하지만, 주전자 같은 다른
            % 객체에는 적용되면 안 됩니다. 따라서 먼저 현재 조명 설정을
            % 백업합니다...
            glPushAttrib(GL.LIGHTING_BIT);

            % ... 그다음 새 광원 위치를 설정합니다 ...
            glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

            % 이 그리기 주기의 시뮬레이션 시간을 계산합니다:
            telapsed = vbl - tstart;

            if shadingavail
                % 입자 분수를 그립니다. 셰이더 프로그램 glsl의 버텍스 셰이더로
                % 물리 계산을 수행합니다:
                glUseProgram(glsl);

                % 갱신된 시뮬레이션 시간을 셰이더에 전달합니다:
                glUniform1f(glGetUniformLocation(glsl, 'Time'), telapsed);

                % 입자를 그립니다. 여기서 particlesxyzt는 위치가 아니라 속도
                % 벡터를 담고 있습니다. 셰이더가 위치 값을 속도로 해석하기
                % 때문입니다!
                moglDrawDots3D(win, particlesxyzt, particleSize, particlecolors, [], 1);

                % 셰이더 그리기를 마쳤습니다:
                glUseProgram(0);
            end

            % ... 백업해 둔 이전 조명 설정을 복원합니다 ...
            glPopAttrib;

            % Screen('Flip')을 호출하기 전에 3D 모드를 수동으로 비활성화합니다!
            Screen('EndOpenGL', win);

            % 스테레오 표시 모드라면 다른 눈의 view에 대해서도 반복합니다...
        end

        % 모든 그래픽 작업의 끝(flip까지)을 표시합니다. GPU가 작업을 최적화할
        % 수 있게 합니다:
        Screen('DrawingFinished', win, 2);

        % 화면에 표시합니다. 어차피 다음 반복에서 glClear() 호출로 지워지므로
        % 여기서는 색상 버퍼를 지우지 않습니다:
        vbl = Screen('Flip', win, vbl + 0.5 * ifi, 2);

        % 마우스 버튼을 누르면 애니메이션이 일시정지됩니다:
        [x,y,buttons] = GetMouse;
        if any(buttons)
            % 계속하려면 마우스 한 번 클릭을 기다립니다:
            GetClicks;
        end
    end
    % 완료. 화면을 닫고 종료합니다:
    sca;

    % KbCheck에서 모든 키를 다시 활성화합니다:
    RestrictKeysForKbCheck([]);

catch
    sca;
    % KbCheck에서 모든 키를 다시 활성화합니다:
    RestrictKeysForKbCheck([]);
    psychrethrow(psychlasterror);
end

return;
