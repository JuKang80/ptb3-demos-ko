function ExpandingRingsDemo(ringtype)
% ExpandingRingsDemo([ringtype=0]) -- GLSL 셰이더와 Psychtoolbox 절차적
% 텍스처(procedural texture)를 이용해 "확장하는 고리(expanding rings)" 자극을 생성합니다.
%
% 이 데모는 Psychtoolbox의 "절차적 텍스처(procedural texture)" 사용법을
% 보여줍니다. 절차적 텍스처는 메모리의 이미지 행렬로 직접 표현되지 않고,
% 텍스처를 그리는 동안 작은 알고리즘(셰이더, shader)에 의해 즉석에서
% 이미지 내용이 생성되는 텍스처입니다. 셰이더는 어떤 수학 공식이나 모델을
% 구현해 평가하여 이미지 내용을 만들거나, 데이터 행렬 내용을 읽어
% 그림으로 변환합니다. Psychtoolbox는 크기 제한이 없고 순수하게 알고리즘으로
% 생성되는 순수 가상 텍스처와, 알고리즘이 텍스처 내용을 변환해
% 그려지는 하이브리드 텍스처를 모두 지원합니다.
%
% 알고리즘은 GLSL 셰이더 프로그램, 즉 vertex
% shader, geometry shader, fragment shader 또는 이들의 조합으로 구현해야 합니다.
% 셰이더 프로그램은 파일에서 읽어 컴파일한 뒤 텍스처 생성 시
% 텍스처에 연결(attach)됩니다. 절차적 텍스처는 적어도 하드웨어
% fragment shader를 충분히 지원하는 그래픽 하드웨어에서만
% 동작합니다.
%
% 이 데모는 확장하고 이동할 수 있는 고리 집합을 보여주는
% 절차적 텍스처를 구현합니다. 셰이더는 순수 가상 텍스처에
% 연결됩니다. 텍스처는 표준 Screen('DrawTexture') 명령으로 그려지며,
% 그리는 동안 그래픽 프로세서가 각 출력 픽셀 위치에서 셰이더를
% 실행해 자극의 이미지 내용을 그리는 중에 즉석에서
% 생성합니다.
%
% 선택적 'ringtype' 파라미터로 여러 고리 모양 중 하나를 고를 수
% 있습니다. 기본값은 0입니다:
%
% 0 = 빨간 고리와 노란 고리 사이가 딱딱하게(하드하게) 전환됩니다.
% 1 = 전환이 부드러운 사인파(sine wave)로 모델링되어, 노란색에서
%     빨간색으로, 다시 되돌아오며 부드럽게 페이드됩니다.
%

% History:
% 19.05.2007 Written. (MK)
% 24.04.2011 Updated to support 'ringtype' parameter and sine-wave rings. (MK)
% 12.06.2011 Updated to use ProceduralShadingAPI for cleaner M-file code. (MK)


% 코드에서 OpenGL 명령을 쓸 수 있도록 OpenGL 핸들을 얻습니다:
global GL;

% OpenGL Psychtoolbox에서 실행 중인지 확인합니다:
AssertOpenGL;

if nargin < 1 || isempty(ringtype)
    ringtype = 0;
end

% 가장 큰 id의 화면(보조 디스플레이)을 선택합니다:
screenid = max(Screen('Screens'));

% 해당 디스플레이에 전체 화면 onscreen 창을 엽니다.
% 배경색은 128, 즉 최대 밝기의 50%인 회색입니다:
win = Screen('OpenWindow', screenid, 128);

% 색상 지정을 0-255 범위 대신 0.0-1.0 범위로 바꿉니다.
% 이런 종류의 자극에는 이 범위가 더 자연스럽습니다:
Screen('ColorRange', win, 1);

% 창 크기 조회: 확장하는 원판 자극의 중심과 반지름을
% 정의하는 데 필요합니다:
[tw, th] = Screen('WindowSize', win);

% 파일에서 'ExpandingRingsShader' fragment program을 불러와
% 컴파일하고 핸들을 반환합니다:
rshader = [PsychtoolboxRoot 'PsychDemos/ExpandingRingsShader.vert.txt'];

if ringtype == 0
    expandingRingShader = LoadGLSLProgramFromFiles({ rshader, [PsychtoolboxRoot 'PsychDemos/ExpandingRingsShader.frag.txt'] }, 1);
    % 고리 하나의 폭(반지름)을 픽셀 단위로:
    ringwidth = 20;
else
    expandingRingShader = LoadGLSLProgramFromFiles({ rshader, [PsychtoolboxRoot 'PsychDemos/ExpandingSinesShader.frag.txt'] }, 1);
    % 고리 하나의 폭(반지름) / 색 사인파 한 주기의 길이(픽셀):
    ringwidth = 200;
end

% 창 전체 크기(tw x th 가상 픽셀)의 순수 가상 텍스처 'ringtex'를 만듭니다.
% expandingRingShader를 연결해 이 텍스처의 "모습(appearance)"을
% 정의합니다:
ringtex = Screen('SetOpenGLTexture', win, [], 0, GL.TEXTURE_RECTANGLE_EXT, tw, th, 1, expandingRingShader);

% 셰이더 바인딩: 바인딩한 뒤에는 자극에 쓸 상수 파라미터, 즉
% GLSL 'uniform' 변수를 설정할 수 있습니다. 이들 파라미터는
% 전체 세션 동안 일정하거나 적어도 드물게만 바뀝니다.
% 빠른 자극 렌더링 루프 밖에서 설정하며, 그래픽 드라이버가
% 빠른 실행을 위해 최적화할 수 있습니다:
glUseProgram(expandingRingShader);

% 'RingCenter' 파라미터를 고리 자극의 중심 위치 [tw/2, th/2]로
% 설정합니다:
glUniform2f(glGetUniformLocation(expandingRingShader, 'RingCenter'), tw/2, th/2);

% 설정 완료, 셰이더 비활성화. 다른 모든 자극 파라미터는
% 각 Screen('DrawTexture') 호출 시 설정해 자극을 다시 그릴 때마다
% 빠르게 동적으로 바꿀 수 있게 합니다:
glUseProgram(0);

% 첫 번째와 두 번째 고리 색을 0.0에서 1.0 사이로 정규화한
% RGBA 벡터로 정의합니다:
firstColor  = [1 0 0 1]; 
secondColor = [1 1 0 1]; 

% 초기 shift 값과 반지름 값은 0입니다. 화면 중앙의 한 점에서
% 시작해 다시 그릴 때마다 1픽셀씩 확장·스크롤되며,
% 화면 전체를 채운 뒤에도 주기적으로 계속
% 스크롤됩니다:
shiftvalue = 0;
count = 0;

% 모니터 refresh 주기(초)를 가져옵니다:
ifi = Screen('GetFlipInterval', win);

% 회색 배경으로 첫 Flip을 수행하고 retrace에 동기화합니다:
vbl = Screen('Flip', win);
ts = vbl;

% 애니메이션 루프: 키를 누를 때까지 실행:
while ~KbCheck
    % 자극의 shift와 반지름을 1씩 증가:
    shiftvalue = shiftvalue + 1;
    radius = shiftvalue;
    count = count + 1;
    
    % 현재 파라미터 설정으로 자극을 그립니다. 절차적 텍스처도
    % 다른 텍스처와 마찬가지로 'DrawTexture'로 그리면 됩니다.
    % 그리기 설정은 모두 기본값을 그대로 두고,
    % 기본 그리기 색상만 바꿉니다. 여기서 기본 그리기 색상은
    % 고리의 색과 ringWidth, Radius, Shift 파라미터를 정의합니다:
    % 추가 파라미터를 담은 벡터의 길이는 4의 배수여야
    % 합니다. 따라서 - 여기에는 파라미터가 7개뿐이므로 - 의미 없는
    % 0 값을 하나 덧붙여 패딩해 총 8개 성분이 되도록 합니다.
    %
    % 짝수 고리에는 'firstColor'를, 홀수 고리에는
    % 'secondColor'를 사용합니다.
    Screen('DrawTexture', win, ringtex, [], [], [], [], [], firstColor, [], [], [secondColor(1), secondColor(2), secondColor(3), secondColor(4), shiftvalue, ringwidth, radius, 0]);
    
    % 다음 비디오 refresh 시점에 자극 제시를 요청:
    vbl = Screen('Flip', win, vbl + ifi/2);
end

% 완료. fps 통계를 출력:
avgfps = count / (vbl - ts);
fprintf('Average redraw rate in Hz was: %f\n', avgfps);

% 창을 닫고 모든 리소스 해제:
sca;
