% HelloShapesDemo - 기본 도형들을 여러 가지 색으로 그려 보는 예제.

% Psychtoolbox가 제대로 설치되어 있는지 확인하고, 기능 수준(feature level) 2로
% 사용할 수 있도록 설정합니다. 기능 수준 2에서는 0~1 정규화 색 범위와 통합 키 매핑을 사용합니다.
PsychDefaultSetup(2);

% 창(window)을 표시할 디스플레이 화면을 선택합니다:
screenid = max(Screen('Screens'));

% 디스플레이 화면 'screenid'에 창을 엽니다. 휘도(luminance) 수준을 0.5로
% 지정해 배경을 50% 회색으로 설정합니다:
win = PsychImaging('Openwindow', screenid, 0.5);

% 텍스트 크기를 크게 설정합니다:
Screen('TextSize', win, 48);

% 화면 중앙에 'Hello World!'를 그리고, '\n' 줄바꿈 표시가 있는 다음 줄에는
% 'Press a key'도 함께 그립니다:
DrawFormattedText(win, 'Hello World!\nPress a key', 'center', 'center');

% 화면에 표시합니다:
Screen('Flip', win);

% 키보드에서 키 입력이 있을 때까지 기다립니다:
KbStrokeWait;

% 기본 도형들을 그려 봅니다:

% 테두리만 있는 사각형과 채운 사각형을 그립니다. 먼저 사각형의 경계 상자(bounding rect)
% [left, top, right, bottom]을 정의합니다:
r1=[0 0 100 100];

% 도우미 함수(help PsychRects)로 사각형을 조작할 수 있습니다.
% 예를 들어 사각형 'r1'을 x, y 오프셋만큼 이동시킵니다:
r2=OffsetRect(r1, 200,200);
r3=OffsetRect(r1, 250,250);
r4=OffsetRect(r1, 300,300);

% 위치 r2에 [red, green, blue] = [1, 0, 0] 색(빨강)으로 사각형 윤곽선을
% 선 너비 1픽셀로 그립니다:
Screen('FrameRect',win, [1, 0, 0], r2, 1);

% 위치 r3에 초록색으로 하나 더 그립니다. 테두리 두께는 4픽셀입니다:
Screen('FrameRect',win, [0, 1, 0], r3, 4);

% 위치 r4에는 파란색으로 테두리 두께 9픽셀짜리를 그립니다:
Screen('FrameRect',win, [0, 0, 1], r4, 9);

% r4에 노란색으로 테두리 두께 1픽셀짜리를 하나 더 그립니다:
Screen('FrameRect',win, [1, 1, 0], r4, 1);

% 위치 r5에는 주황색으로 채운 사각형을 그립니다:
r5=OffsetRect(r1, 100,300);
Screen('FillRect', win, [0.8, 0.5, 0.0], r5);

% 타원(oval)도 몇 개 그립니다:
r6=OffsetRect([0 0 160 80], 10,150);
Screen('FillOval', win, [0.0, 0.5, 0.8], r6);

% (100,100)에서 (400, 400)까지 흰색(=1.0 강도) 선을 3픽셀 두께로 그립니다:
Screen('DrawLine', win, 1, 100,100, 400,400, 3);

% 채운 다각형과 테두리만 있는 다각형을 그립니다:
polyCenterX=500;
polyCenterY=300;
numPoints=15;
polyRadius=50;

% 중심이 [polyCenterX, polyCenterY]이고 반지름이 'polyRadius'인 원 위의
% 무작위 위치에 'numPoints'개의 점을 배치합니다. 이를 위해 원 위에서
% 무작위 각도를 고르고 삼각함수로 각 점의 [x,y] 위치를 계산합니다.
% 'polyPoints'는 다각형을 정의하는 [x,y] 점들의 목록입니다:
ClockRandSeed;
angles=sort(rand(1,numPoints) * 2 * pi);
polyPoints=round([ [cos(angles)*polyRadius+polyCenterX]', [sin(angles)*polyRadius+polyCenterY]'])

% 채운 다각형을 그립니다:
Screen('FillPoly', win, [0.5, 0.5, 1], polyPoints);

% 세로 위치를 바꿔 다각형 윤곽선을 그립니다:
polyCenterY=150;
polyPoints=round([ [cos(angles)*polyRadius+polyCenterX]', [sin(angles)*polyRadius+polyCenterY]']);

% 다각형 윤곽선만 그립니다:
Screen('FramePoly', win, [0.0, 0.5, 0.5], polyPoints,2);

% 이번에는 시작 위치 [x,y] = [10, 40]에 안내 문구를 파란색으로 그립니다:
DrawFormattedText(win, 'Hello World!\nPress a key', 10, 40, [0 0 1]);

% 화면에 표시합니다:
Screen('Flip', win);

% 키보드에서 키 입력이 있을 때까지 기다립니다:
KbStrokeWait;

% 끝났습니다. 창을 닫고 정리합니다.
sca;
