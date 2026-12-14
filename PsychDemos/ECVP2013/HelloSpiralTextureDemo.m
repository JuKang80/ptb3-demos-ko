% SpiralTextureDemo

% Peter Scarfe 작성.

PsychDefaultSetup(2);

% 화면(Screen) 번호들을 가져옵니다.
screens = Screen('Screens');

% 외부 화면이 있으면 그 화면에 그리도록 선택합니다.
screenNumber = max(screens);

% 회색과 흰색을 정의합니다.
white = WhiteIndex(screenNumber);
grey = GrayIndex(screenNumber);
inc = white - grey;

% 화면에 창(window)을 엽니다.
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, grey);

% 화면에 띄운 창의 크기를 가져옵니다.
[screenXpixels, screenYpixels] = Screen('WindowSize', window);

% 창의 중심 좌표를 구합니다.
[xCenter, yCenter] = RectCenter(windowRect);

% 부드러운(anti-aliased) 선을 그리기 위해 alpha-blending을 설정합니다.
Screen('BlendFunction', window, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

% meshgrid 명령으로 X, Y 좌표를 정의하고, 이를 극좌표로 변환한 뒤
% 마지막으로 나선(spiral) 텍스처를 정의하는 방식으로
% 간단한 나선 텍스처를 만듭니다.
[x, y] = meshgrid(-120:1:120, -120:1:120);
[th, r] = cart2pol(x, y);
spiral = grey + inc .* cos(r / 5 + th * 5);

% 만든 나선 텍스처를 그리기용 화면 Texture로 만듭니다.
spiralTexture = Screen('MakeTexture', window, spiral)

% 흑백 텍스처도 그릴 때 색상 변조(color modulation)할 수 있다는 것을
% 보여 주기 위해 텍스처 네 개를 그립니다.
yPos = yCenter;
xPos = linspace(screenXpixels * 0.2, screenXpixels * 0.8, 4);

% 나선 텍스처의 목적지 사각형(destination rectangle)을 정의합니다. 이 예제에서는
% 실제 텍스처와 같은 크기로 두지만, 꼭 같을 필요는 없습니다.
% 참고: ScaleSpiralTextureDemo, CheckerboardTextureDemo.
[s1, s2] = size(x);
baseRect = [0 0 s1 s2];
dstRects = nan(4, 4);
for i = 1:4
    dstRects(:, i) = CenterRectOnPointd(baseRect, xPos(i), yPos);
end

% 색상 변조(Color Modulation)
colorMod = [1 1 1; 1 0 0; 0 1 0; 0 0 1]';

% 모든 텍스처를 한 번에 화면에 그립니다(batch draw).
Screen('DrawTextures', window, spiralTexture, [], dstRects, [], [], [], colorMod);

% 화면에 표시합니다(Flip).
Screen('Flip', window);

% 키 입력을 기다립니다.
KbStrokeWait;

% 화면을 정리하고 종료합니다.
sca;
