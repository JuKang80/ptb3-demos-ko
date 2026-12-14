function DriftDemo4(angle, cyclespersecond, freq, gratingsize, internalRotation)
% function DriftDemo4([angle=0][, cyclespersecond=1][, freq=1/360][, gratingsize=360][, internalRotation=0])
% ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령으로 움직이는 격자(grating)를 표시합니다.
% 이 데모는 procedural texture mapping을 이용해 이런 격자를 빠르게 그리는
% 방법을 보여줍니다. GLSL 셰이딩 언어와 vertex/fragment shader를 지원하는
% 하드웨어에서만 동작합니다. 키보드의 아무 키나 누르면 데모가 끝납니다.
%
% 격자는 텍스처에 미리 인코딩하지 않고, 그래픽 프로세서(GPU)에서 작은
% 알고리즘, 즉 procedural texture shader를 실행해 그리는 동안 실시간으로
% 계산합니다.
%
% 이 방식은 매우 빠르고 효율적입니다! 격자의 모든 매개변수를 동적으로
% 바꿀 수 있습니다. Gabor에 비슷한 접근을 쓰려면 ProceduralGaborDemo를
% 참고하세요. Gabor 패치를 한 번에 아주 많이 그리는 매우 빠른 방법은
% ProceduralGarboriumDemo를 참고하세요. 그 데모의 코드와 이 데모의 설정
% 코드를 섞으면 여러 사인 격자를 쉽게 그리도록 고쳐 쓸 수 있습니다.
%
% 선택적 매개변수:
% 'angle' = 격자의 회전 각도(도).
% 'internalRotation' = 회전할 대상이 직사각형 이미지 패치(기본값)인지,
% 아니면 직사각형 패치 내부의 격자인지 정합니다.
% gratingsize = 2D 격자 패치의 크기(픽셀).
% freq = 사인 격자의 주파수(픽셀당 사이클 수).
% cyclespersecond = 드리프트 속도(초당 사이클 수).
%

% History:
% 3/1/9  mk   Written.

% OpenGL Psychtoolbox에서 실행되는지 확인합니다:
AssertOpenGL;

% 격자 패치의 초기 자극 매개변수:

if nargin < 5 || isempty(internalRotation)
    internalRotation = 0;
end

if internalRotation
    rotateMode = kPsychUseTextureMatrixForRotation;
else
    rotateMode = [];
end

if nargin < 4 || isempty(gratingsize)
    gratingsize = 360;
end

% res는 x, y 방향으로 패치의 전체 크기, 즉 수학적 지지 영역의 가로와
% 세로 길이입니다:
res = [gratingsize gratingsize];

if nargin < 3 || isempty(freq)
    % 격자의 주파수(픽셀당 사이클 수): 여기서는 픽셀당 0.01 사이클입니다:
    freq = 1/360;
end

if nargin < 2 || isempty(cyclespersecond)
    cyclespersecond = 1;
end

if nargin < 1 || isempty(angle)
    % 격자의 기울기 각도:
    angle = 0;
end

% 절대 디스플레이 강도 범위를 단위로 한 격자의 진폭입니다. 0.5로
% 설정하면 격자는 -0.5에서 0.5까지의 범위에 걸쳐, 즉 전체 표시 가능
% 범위의 1.0 == 100%를 차지합니다. 격자의 배경색과 오프셋을 0.5
% (== 명목 강도의 50% == 보기 좋은 중성 회색)로 선택하면, 사인파 값은
% 최솟값의 0 = 완전한 검정부터 최댓값의 1 = 최대 흰색까지 이어집니다.
% 진폭이 0.5보다 크면 격자의 일부가 컴퓨터 디스플레이의 표시 가능 범위
% 밖에 놓이게 되므로 의미가 없습니다:
amplitude = 0.5;

% 화면 번호가 가장 큰 디스플레이를 선택합니다. 디스플레이가 두 개인
% 구성에서는 보조 디스플레이에 표시하게 됩니다:
screenid = max(Screen('Screens'));

% 그 디스플레이에 전체 화면 온스크린 창을 열고 배경색을 128 = 회색,
% 즉 최대 강도의 50%로 선택합니다:
win = Screen('OpenWindow', screenid, 128);

% GLSL 셰이딩 언어가 지원되는지 확인합니다:
AssertGLSL;

% 나중에 애니메이션 타이밍을 제어하려고 화면 갱신 주기를 가져옵니다:
ifi = Screen('GetFlipInterval', win);

% phase는 사인 격자에 적용되는 위상 이동(도, 0-360 등)입니다:
phase = 0;

% 다시 그릴 때마다 증가할 위상 이동량을 계산합니다:
phaseincrement = (cyclespersecond * 360) * ifi;

% 지지 영역이 res(1) x res(2) 픽셀이고 RGB 색상 오프셋이 0.5인
% (50% 회색) 격자용 procedural 사인 격자 텍스처를 만듭니다.
gratingtex = CreateProceduralSineGrating(win, res(1), res(2), [0.5 0.5 0.5 0.0]);

% 키보드의 모든 키가 떼어질 때까지 기다린 뒤 수직 동기 신호에 맞춥니다:
KbReleaseWait;
vbl = Screen('Flip', win);

% 애니메이션 루프: 키를 누를 때까지 반복합니다...
while ~KbCheck
    % 격자 애니메이션 매개변수를 갱신합니다:
    
    % 위상을 1도씩 증가시킵니다:
    phase = phase + phaseincrement;
    
    % 지정한 회전 'angle', 사인 격자의 'phase' 이동과 진폭으로 격자를
    % 화면 중앙에 그립니다. 회전은 설정된 'rotateMode'를 따릅니다.
    % 마지막 인자에 4번째 성분 0을 덧붙여 길이를 맞춥니다. 이 인자는
    % 성분 수가 4의 정수배인 벡터여야 하므로, 이 경우 4개 성분을 가져야
    % 합니다:
    Screen('DrawTexture', win, gratingtex, [], [], angle, [], [], [], [], rotateMode, [phase, freq, amplitude, 0]);

    % 다음 리프레시에 표시합니다:
    vbl = Screen('Flip', win, vbl + 0.5 * ifi);
end

% 끝났습니다. 창을 닫습니다. 이때 다른 자원들도 모두 해제됩니다:
sca;

% 안녕히!
return;
