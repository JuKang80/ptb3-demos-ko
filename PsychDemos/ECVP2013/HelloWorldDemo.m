% HelloWorld - 시각 자극을 보여 주는 가장 최소한의 예제.

% Psychtoolbox가 제대로 설치되어 있는지 확인하고, 기능 수준(feature level) 2로
% 사용할 수 있도록 설정합니다. 기능 수준 2에서는 0~1 정규화 색 범위와 통합 키
% 매핑을 사용합니다. 따라서 모든 색상/강도 값을 0.0(출력 강도 0%)부터
% 1.0(출력 강도 100%)까지의 정규화된 범위로 지정할 수 있습니다.
PsychDefaultSetup(2);

% 창(window)을 띄울 디스플레이 화면(Screen)을 선택합니다.
% 먼저 사용 가능한 모든 디스플레이 화면 목록을 가져와 'screens' 벡터에 저장합니다.
screens = Screen('Screens')

% 'screens'에는 0부터 n까지 번호가 매겨진 사용 가능한 디스플레이 화면 목록이
% 들어 있습니다. 0은 보통 첫 번째 디스플레이이거나 노트북의 내장
% 평면 패널에 해당합니다. 여기서는 가장 큰(max) 화면 번호를 'screenid'로 선택해
% 창을 표시합니다.
screenid = max(screens)

% 'screenid' 화면에 기본 배경색(흰색)으로 창을 엽니다.
win = PsychImaging('Openwindow', screenid)

% 텍스트 크기를 크게 설정합니다.
Screen('TextSize', win, 48);

% 화면 중앙에 'Hello World!'를 그립니다.
DrawFormattedText(win, 'Hello World!', 'center', 'center');

% 그린 내용을 화면에 실제로 표시합니다(Flip).
Screen('Flip', win);

% 키보드 입력이 있을 때까지 기다립니다.
KbStrokeWait;

% 끝났습니다. 창을 닫고 정리합니다.
sca;
