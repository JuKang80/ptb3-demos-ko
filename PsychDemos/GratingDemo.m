function GratingDemo
% GratingDemo (한글 주석 번역판 - 실행 코드 원본 100% 동일)
%
% 정지된 격자(grating) 자극을 화면에 표시합니다.
% 참고: DriftDemo, DriftDemo2, DriftDemo3, DriftWaitDemo.

% ---------- 프로그램 변경 이력 (원본 유지) ----------

% 07/01/1999 dgp 임의 방향(각도) 지원 추가.
% 12/10/2001 awi 폰트 조건 분기 추가.
% 02/21/2002 dgp DriftDemo 언급 추가.
% 04/03/2002 awi 어긋나 있던 OS9 버전과 Windows 버전 통합.
% 04/13/2002 dgp Arial 폰트 사용으로 조건 분기 제거.
% 07/15/2003 dgp f와 lambda 설명 주석 추가.
% 08/16/2006 rhh tiltInDegrees, pixelsPerPeriod, periodsCoveredByOneStandardDeviation,
%                widthOfGrid 등 사용자 친화적 파라미터 추가.
% 08/18/2006 rhh 주석 보강 및 구역별 주석 헤더 추가.
% 10/04/2006 dhb 경고 출력 최소화.
% 10/11/2006 dhb 사용 가능한 최대 번호 화면 선택.
% 10/14/2006 dhb 변경한 환경 설정 저장·복구 및 상세 주석 추가.
% 07/12/2006 prf 격자 회전 계산 방식 변경.

% ---------- 파라미터 설정 ----------
% 프로그램에 사용할 파라미터를 초기화합니다.

% 스크립트 실행 시 MATLAB이 소스 코드를 명령창에 다시 출력하지 않게 합니다.
echo off

% *** 격자를 회전시키려면 tiltInDegrees 값을 바꾸세요.
tiltInDegrees = 7; % 격자의 기울기 (도 단위)
tiltInRadians = tiltInDegrees * pi / 180; % 격자의 기울기 (라디안 단위)

% *** 격자 줄무늬 주기(간격)를 넓히려면 pixelsPerPeriod 값을 키우세요.
pixelsPerPeriod = 33; % 한 주기(흰줄+검은줄)가 차지하는 픽셀 수
spatialFrequency = 1 / pixelsPerPeriod; % 1픽셀당 몇 주기가 들어가는지 (공간주파수)
radiansPerPixel = spatialFrequency * (2 * pi); % = (픽셀당 주기 수) * (한 주기당 2*pi 라디안)

% *** 가우시안 마스크를 키우려면 periodsCoveredByOneStandardDeviation 값을 키우세요.
% "periodsCoveredByOneStandardDeviation" 파라미터는
% 가우시안 마스크 반지름의 1표준편차 안에 들어가는
% 줄무늬 주기 수와 대략 같습니다.
periodsCoveredByOneStandardDeviation = 1.5;
% "gaussianSpaceConstant" 파라미터는
% 가우시안 마스크 반지름의 1표준편차에 해당하는
% 픽셀 수와 대략 같습니다.
gaussianSpaceConstant = periodsCoveredByOneStandardDeviation  * pixelsPerPeriod;

% *** 격자 가장자리가 잘리면 widthOfGrid 값을 키우세요.
widthOfGrid = 400;
halfWidthOfGrid = widthOfGrid / 2;
widthArray = (-halfWidthOfGrid) : halfWidthOfGrid;  % meshgrid를 만들 때 사용하는 좌표 배열

% try-catch 블록에 대한 설명은 맨 아래 "에러 처리" 구역을 참고하세요.
try
  % ---------- 창 설정 ----------
  % 화면 창을 엽니다.

  % Screen은 창을 열 때 여러 설정·성능 검사를 수행하며 상세 로그를 출력합니다.
  % 아래 두 명령은 그 검사 출력을 줄여 데모가 곧바로 실행되게 합니다.
  % 상세 검사가 필요하면 ScreenTest를 참고하세요.
  oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
  oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);

  % 연결된 모니터 개수를 확인하고 가장 큰 화면 번호를 사용합니다.
  whichScreen = max(Screen('Screens'));

  % 선택한 모니터에 그래픽 창을 엽니다.
  % 모니터가 여러 대 연결되어 있으면 두 번째 인자에 원하는 번호를 지정할 수 있습니다.
  % 예: Screen('OpenWindow', 2)
  window = Screen('OpenWindow', whichScreen);

  % 마우스 커서를 숨깁니다.
  HideCursor;

  % ---------- 색상 설정 ----------
  % 색상 값을 조회합니다.

  % 검은색·흰색·회색에 해당하는 색상 코드를 가져옵니다.
  black = BlackIndex(window);  % 검은색 CLUT 색상 코드 조회
  white = WhiteIndex(window);  % 흰색 CLUT 색상 코드 조회
  gray = (black + white) / 2;  % 중간 회색 CLUT 색상 코드 계산
  if round(gray)==white
    gray=black;
  end

  % 흰색과 회색 차이의 절댓값을 쓰면, 흰색 코드가 검은색보다 크든 작든
  % 격자 대비가 일관되게 유지됩니다.
  absoluteDifferenceBetweenWhiteAndGray = abs(white - gray);

  % ---------- 이미지(행렬) 생성 ----------
  % 이미지를 2차원 행렬에 저장합니다.

  % 2차원 정사각형 좌표 격자를 만듭니다.
  % 격자의 각 원소 i = i(x0, y0)에 대해 x(x0, y0)는 x좌표,
  % y(x0, y0)는 y좌표에 해당합니다.
  [x y] = meshgrid(widthArray, widthArray);

  % 기존 탄젠트 방식(gradient = y - tan(tiltInRadians) .* x)을 sin/cos 방식으로 교체했습니다(DriftDemo 기반).
  % 탄젠트는 theta가 pi/2 근처일 때 정의되지 않고, 각도에 따라 격자 주기가 변하는 문제가 있었습니다.

  a=cos(tiltInRadians)*radiansPerPixel;
  b=sin(tiltInRadians)*radiansPerPixel;

  % meshgrid를 사인파 격자로 변환합니다.
  % 각도 theta를 따라 같은 값을 가지며, 사인파 주기가 "pixelsPerPeriod" 픽셀이 됩니다.
  % gratingMatrix의 각 원소는 -1과 +1 사이입니다: -1 <= gratingMatrix(x0, y0) <= 1
  gratingMatrix = sin(a*x+b*y);

  % 원점 중심의 원형 가우시안 마스크를 생성합니다.
  % 반지름 1표준편차에 해당하는 픽셀 수는 대략 "gaussianSpaceConstant"입니다.
  % 원형/타원형 가우시안 분포 참고: http://mathworld.wolfram.com/GaussianFunction.html
  % circularGaussianMaskMatrix의 각 원소는 e의 음수 거듭제곱이므로
  % 항상 0보다 크고 1 이하입니다:
  % 0 < circularGaussianMaskMatrix(x0, y0) <= 1
  circularGaussianMaskMatrix = exp(-((x .^ 2) + (y .^ 2)) / (gaussianSpaceConstant ^ 2));

  % gratingMatrix는 -1~+1, circularGaussianMaskMatrix는 0~1 범위이므로
  % 두 행렬을 원소별로 곱한 imageMatrix도 -1~+1 범위가 됩니다.
  % -1 <= imageMatrix(x0, y0) <= 1
  imageMatrix = gratingMatrix .* circularGaussianMaskMatrix;

  % -1~+1 사이의 imageMatrix에 대비 폭(absoluteDifferenceBetweenWhiteAndGray)을 곱하고
  % 회색 기준(gray)을 더해 실제 화면 회색조(0~255)로 변환합니다:
  % 값이 -1이면 검은색, 0이면 회색, +1이면 흰색 픽셀이 됩니다.
  grayscaleImageMatrix = gray + absoluteDifferenceBetweenWhiteAndGray * imageMatrix;

  % ---------- 이미지 화면 표시 ----------
  % 만든 이미지를 창에 표시합니다.

  % 창 전체를 회색으로 칠합니다.
  Screen('FillRect', window, gray);

  % 이미지 행렬을 창에 그립니다.
  Screen('PutImage', window, grayscaleImageMatrix);

  % 안내 글자를 창에 출력합니다.
  currentTextRow = 0;
  Screen('DrawText', window, sprintf('black = %d, white = %d', black, white), 0, currentTextRow, black);
  currentTextRow = currentTextRow + 20;
  Screen('DrawText', window, 'Press any key to exit.', 0, currentTextRow, black);

  % 백버퍼에 그린 내용을 실제 모니터 화면에 반영합니다.
  Screen('Flip', window);

  % 사용자가 아무 키나 누를 때까지 기다립니다.
  KbWait;

  % ---------- 창 정리 ----------

  % 열린 모든 창을 닫습니다.
  sca;

  % 마우스 커서를 복구합니다.
  ShowCursor;

  % 변경했던 환경 설정을 원래대로 복구합니다.
  Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
  Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
catch
  % ---------- 에러 처리 ----------
  % 코드 실행 중 에러가 발생하면 여기로 넘어옵니다.

  % try-catch 블록은 에러가 나더라도 Screen이 화면을 복구하고 MATLAB 명령창으로 돌아오게 보장합니다.
  % 이 블록이 없으면 에러 발생 시 Screen이 화면을 계속 점유해 MATLAB 프롬프트를 볼 수 없게 됩니다.
  sca;

  % 마우스 커서를 복구합니다.
  ShowCursor;

  % 변경했던 환경 설정을 원래대로 복구합니다.
  Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
  Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);

  % 사용자가 에러 원인을 확인할 수 있도록 에러를 다시 출력합니다.
  psychrethrow(psychlasterror);
end
