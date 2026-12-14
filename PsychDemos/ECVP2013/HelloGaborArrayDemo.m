% GaborArrayDemo - 부동소수점 블렌딩으로 Gabor 배열을 그리는 예제.

% Written by Peter Scarfe

PsychDefaultSetup(2);

% 화면 번호
screenNumber = max(Screen('Screens'));

% 검은색, 흰색, 회색 정의
white = WhiteIndex(screenNumber);
grey = GrayIndex(screenNumber);
black = BlackIndex(screenNumber);

% 화면 열기
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32Bit');
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, grey);

% 프레임 지속 시간 조회
ifi = Screen('GetFlipInterval', window);

% 최대 우선순위 수준
topPriorityLevel = MaxPriority(window);

% 창의 중심 좌표 구하기
[xCenter, yCenter] = RectCenter(windowRect);

%--------------------
% Gabor 정보
%--------------------

% 크기
gaborDimPix = 55;

% 가우시안의 Sigma
sigma = gaborDimPix / 6;

% 눈에 띄는 주요 파라미터
orientation = 90;
contrast = 0.5;
aspectRatio = 1.0;

% 공간 주파수(픽셀당 주기)
% 한 주기 = 회색-검은색-회색-흰색-회색, 즉 검은 로브(lobe) 하나와 흰 로브 하나
numCycles = 3;
freq = numCycles / gaborDimPix;

% 절차적(procedural) Gabor Texture 만들기
gabortex = CreateProceduralGabor(window, gaborDimPix, gaborDimPix, [], [0.5 0.5 0.5 0.0], 1, 0.5);

% Gabor들의 위치
dim = 8;
[x, y] = meshgrid(-dim:dim, -dim:dim);

% 배열 중심에서 각 Gabor까지의 거리를 "Gabor 개수" 단위로 계산합니다
dist = sqrt(x.^2 + y.^2);

% 안쪽 고리(annulus) 잘라 내기
innerDist = 3.5;
x(dist <= innerDist) = nan;
y(dist <= innerDist) = nan;

% 바깥쪽 고리 잘라 내기
outerDist = 10;
x(dist >= outerDist) = nan;
y(dist >= outerDist) = nan;

% 유한한 값만 선택
x = x(isfinite(x));
y = y(isfinite(y));

% 고리 좌표를 화면 중앙에 맞춥니다
xPos = x .* gaborDimPix + xCenter;
yPos = y .* gaborDimPix + yCenter;

% Gabor 개수 세기
nGabors = numel(xPos);

% 배열에 속한 모든 Gabor의 목적지 rect 만들기
baseRect = [0 0 gaborDimPix gaborDimPix];
allRects = nan(4, nGabors);
for i = 1:nGabors
    allRects(:, i) = CenterRectOnPointd(baseRect, xPos(i), yPos(i));
end

% 2D 전역 운동의 이동 속도
degPerSec = 360 * 4;
degPerFrame =  degPerSec * ifi;

% Gabor의 방향을 무작위로 정하고 각 Gabor의 이동 속도를 구합니다.
% 전역 운동 방향과 각도 사이의 코사인 값에 전역 운동 속도를 곱해 계산하며,
% 여기서는 전역 운동 방향이 0이라 사용한 각도의 코사인 값이 그대로 됩니다.
% 그릴 때 배열의 방향을 다시 맞춥니다.
gaborAngles = rand(1, nGabors) .* 180 - 90;
degPerFrameGabors = cosd(gaborAngles) .* degPerFrame;

% Gabor의 위상을 무작위로 정하고 속성 행렬(properties matrix)을 만듭니다.
% 원한다면 여기서처럼 방향과 이동 속도만이 아니라 모든 차원에서 각 Gabor마다
% 다른 속성을 줄 수도 있습니다.
% 이것이 절차적 Texture를 사용하는 장점입니다.
phaseLine = rand(1, nGabors) .* 360;
propertiesMat = repmat([NaN, freq, sigma, contrast, aspectRatio, 0, 0, 0], nGabors, 1);
propertiesMat(:, 1) = phaseLine';

% 회색 배경으로 첫 Flip을 수행하고 화면 수직 동기(retrace)에 맞춥니다:
vbl = Screen('Flip', window);

% 다시 그리기 전에 기다릴 프레임 수
waitframes = 1;

% 애니메이션 루프
while ~KbCheck

    % Gabor를 그리는 데 맞는 블렌드 함수 설정
    Screen('BlendFunction', window, 'GL_ONE', 'GL_ZERO');

    % 모든 Gabor를 화면에 한꺼번에 그립니다
    Screen('DrawTextures', window, gabortex, [], allRects, gaborAngles - 90, [], [], [], [],...
        kPsychDontDoRotation, propertiesMat');

    % 배열 중앙에 안티에일리어싱된 고정점(fixation point)을 그리기 위해
    % 블렌드 함수를 바꿉니다
    Screen('BlendFunction', window, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

    % 고정점 그리기
    Screen('DrawDots', window, [xCenter; yCenter], 10, black, [], 2);


    % 그린 내용을 화면에 Flip합니다
    vbl = Screen('Flip', window, vbl + (waitframes - 0.5) * ifi);

    % Gabor의 위상을 증가시킵니다
    phaseLine = phaseLine + degPerFrameGabors;
    propertiesMat(:, 1) = phaseLine';

end

% 키보드 입력 대기
KbStrokeWait;

% 정리
sca;
