% HelloAlphaDemo -- Alpha 블렌딩(투명도 혼합)의 최소 시연 예제.
%
% Peter Scarfe가 작성한 코드를 바탕으로 한 예제입니다.
%

PsychDefaultSetup(2);

% 화면(Screen) 번호들을 가져옵니다.
screens = Screen('Screens');

% 외부 화면이 있으면 그 화면에 그리도록 선택합니다.
screenNumber = max(screens);

% 흰색(white)에 해당하는 색상 값을 가져옵니다.
white = WhiteIndex(screenNumber)

% 흰색 배경의 창(window)을 화면에 엽니다.
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, white);

% Alpha 블렌딩을 위한 혼합 함수(BlendFunction)를 설정합니다.
Screen('BlendFunction', window, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

% 창의 중심 좌표를 구합니다.
[xCenter, yCenter] = RectCenter(windowRect);

% 300 x 300 픽셀 크기의 기본 사각형(Rect)을 만듭니다.
baseRect = [0 0 300 300];

% 세 개 사각형의 화면 X, Y 위치를 지정합니다.
squareXpos = [xCenter - 200 xCenter + 200 xCenter];
squareYpos = [yCenter yCenter yCenter + 200];
numSqaures = length(squareXpos);

% 색상을 빨강, 초록, 파랑으로 지정합니다. 네 번째 값은 "alpha" 값입니다.
% alpha 값도 일반 색상처럼 0~255 범위의 값을 가지지만, 이제 0 = 완전 투명, 255 = 완전 불투명입니다.
% 이제 RGB 삼중값은 RGBA 값이 됩니다.
% [역주] 원문은 0~255 범위라고 적었지만, 이 데모는 PsychDefaultSetup(2)의 정규화 색상(0~1)을 사용하므로 실제 alpha 값은 0~1 범위(0 = 완전 투명, 1 = 완전 불투명)입니다.
allColors = [1 0 0 1; 0 1 0 1; 0 0 1 0.5]';

% 사각형 좌표들을 만듭니다.
allRects = nan(4, 3);
for i = 1:numSqaures
    allRects(:, i) = CenterRectOnPointd(baseRect, squareXpos(i), squareYpos(i));
end

% 사각형들을 화면에 그립니다.
Screen('FillRect', window, allColors, allRects);

% 화면에 표시합니다(Flip).
Screen('Flip', window);

% 키 입력을 기다립니다.
KbStrokeWait;

% 화면을 정리하고 종료합니다.
sca;
