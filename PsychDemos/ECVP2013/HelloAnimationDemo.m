% HelloAnimationDemo -- 간단한 사인파(sinusoidal) 운동 애니메이션을 보여 줍니다.

% Peter Scarfe가 작성한 코드를 바탕으로 한 예제입니다.

PsychDefaultSetup(2);

% 화면(Screen) 번호들을 가져옵니다.
screens = Screen('Screens');

% 외부 화면이 있으면 그 화면에 그리도록 선택합니다.
screenNumber = max(screens);

% 검정과 흰색을 정의합니다.
white = WhiteIndex(screenNumber);
black = BlackIndex(screenNumber);

% 화면에 창(window)을 엽니다.
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, black);

% 화면에 띄운 창의 크기를 가져옵니다.
[screenXpixels, screenYpixels] = Screen('WindowSize', window);

% 프레임 지속 시간(frame duration)을 조회합니다.
ifi = Screen('GetFlipInterval', window);

% 창의 중심 좌표를 구합니다.
[xCenter, yCenter] = RectCenter(windowRect);

% 200 x 200 픽셀 크기의 기본 사각형(Rect)을 만듭니다.
baseRect = [0 0 200 200];

% 사각형의 색을 빨간색으로 지정합니다.
rectColor = [1 0 0];

% 사각형은 사인파(sine wave) 함수를 따라 화면의 왼쪽과 오른쪽으로
% 진동합니다. 아래는 사인파의 매개변수입니다.
% 참고: http://en.wikipedia.org/wiki/Sine_wave
amplitude = screenXpixels * 0.25;
frequency = 0.2;
angFreq = 2 * pi * frequency;
startPhase = 0;
time = 0;

% 동기화하고 타임스탬프(timestamp)를 받아옵니다.
vbl = Screen('Flip', window);
waitframes = 1;

% 최대 우선순위(priority) 수준
topPriorityLevel = MaxPriority(window);
Priority(topPriorityLevel);

KbReleaseWait;

% 키를 누를 때까지 애니메이션을 반복합니다.
while ~KbCheck

    % 이번 프레임에서 사각형의 위치
    xpos = amplitude * sin(angFreq * time + startPhase);

    % 이 위치를 화면 중심 좌표에 더합니다. 이 점을 기준으로
    % 사각형이 진동하게 됩니다.
    squareXpos = xCenter + xpos;

    % 사각형의 중심을 화면 중앙에 맞춥니다.
    centeredRect = CenterRectOnPointd(baseRect, squareXpos, yCenter);

    % 사각형을 화면에 그립니다.
    Screen('FillRect', window, rectColor, centeredRect);

    % 화면에 표시합니다(Flip).
    vbl  = Screen('Flip', window, vbl + (waitframes - 0.5) * ifi);

    % 시간을 증가시킵니다.
    time = time + ifi;

end

% 화면을 정리하고 종료합니다.
sca;
