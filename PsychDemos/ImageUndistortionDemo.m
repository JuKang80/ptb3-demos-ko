function ImageUndistortionDemo(calibfilename, imagefilename)
% ImageUndistortionDemo(calibfilename [, imagefilename])
%
% GPU 가속으로 이미지의 기하 보정(geometric undistortion)을 수행하는 방법을
% 아주 간단히 보여 주는 스케치 수준의 데모입니다.
%
% 'calibfilename'은 PsychImaging의 'GeometryCorrection' 작업에서도 사용하는
% 캘리브레이션 파일 이름이며, DisplayUndistortionBVL, DisplayUndistortionCSV,
% DisplayUndistortionBezier 등 사용 가능한 캘리브레이션 절차 중 하나로
% 생성합니다.
%
% 'imagefilename'은 처리할 이미지 파일의 선택적 이름입니다. 생략하면 기본
% 토끼(bunny) 이미지를 사용합니다. 'checkerboard'로 지정하면 체커보드 패턴을
% 사용합니다.
%
% 보정된(undistorted) 이미지가 표시된 후 아무 키나 누르면 데모가 종료됩니다.
%
% 이 데모는 바로 쓸 수 있는 plug & play 해법이라기보다, 목적에 맞는 코드를
% 작성할 때 출발점으로 삼으라는 템플릿에 가깝습니다.
%

% History:
% 7/27/2008 mk Written.
% 7/25/2015 mk Updated.

% PTB-3에서 실행 중인지 기본 확인:
AssertOpenGL;

if nargin < 1 || isempty(calibfilename)
  error('Required calibfilename missing.');
end

if nargin < 2
  imagefilename = [];
end

if isempty(imagefilename)
  imagefilename = [PsychtoolboxRoot 'PsychDemos/konijntjes1024x768.jpg'];
end

% 평소처럼 출력할 화면을 선택합니다:
screenid=max(Screen('Screens'));

% 고속 오프스크린 창 지원만 활성화합니다. 여기서는 전체 파이프라인까지 필요하지 않습니다:
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseFastOffscreenWindows');
w=PsychImaging('OpenWindow', screenid, 0);

if ~strcmpi(imagefilename, 'checkerboard')
  % 테스트용으로 기본 bunny 그림을 사용합니다:
  img = imread(imagefilename);
else
  % 체커보드 패턴을 사용합니다:
  [ww, wh] = Screen('WindowSize', w);
  checkSize = 105;
  img = 255 * double(checkerboard(checkSize,round(wh/checkSize/2),round(ww/checkSize/2)) > 0.5);
end

mytex=Screen('MakeTexture', w, img);

% 보정을 적용할 입력 이미지의 크기, 즉 오프스크린 창의 크기입니다:
srcSize = Screen('Rect', mytex);

% 큰 입력 이미지 버퍼의 예시로, 크기가 큰 오프스크린 창을 준비합니다.
% Screen('MakeTexture')로 만든 일반 Texture나 Texture handle을 반환하는
% 다른 함수를 사용해도 됩니다:
[exampleImage, woffrect] = Screen('OpenOffscreenWindow', w, 0, srcSize);

% 원하는 보정 및 축소 이미지 크기에 맞는 오프스크린 창을 대상 버퍼로 만듭니다:
undistortedImage = Screen('OpenOffscreenWindow', w, 128, srcSize);

% 온스크린 창 'w'용 빈 이미지 처리 operator를 만듭니다:
gloperator = CreateGLOperator(w);

% gloperator에 이미지 undistortion 작업을 만들어 추가합니다:
% 캘리브레이션 설정: 'calibfilename'은 undistortion과 스케일링을 정의하는
% 캘리브레이션 파일 경로입니다. 73, 73은 warp-mesh의 해상도이며,
% DisplayUndistortionBVL 방식을 사용할 때만 쓰이고 다른 캘리브레이션 방식에서는
% 이 해상도 파라미터가 무시됩니다.
%
% mesh 해상도를 높이면 undistortion이 더 정밀해지지만 그리는 시간이
% 길어집니다. 'exampleImage'는 나중에 사용할 입력 이미지와 크기, color depth,
% format이 같은 Texture 또는 오프스크린 창의 handle이어야 합니다. 그렇지
% 않으면 예상치 못한 문제가 생깁니다.
AddImageUndistortionToGLOperator(gloperator, exampleImage, calibfilename, 0, 73, 73);

% 원본 이미지를 exampleImage에 그리고 오프스크린 창 크기로 확대합니다:
Screen('DrawTexture', exampleImage, mytex, [], woffrect);

% 설명용으로 중앙에 텍스트를 그립니다...
Screen('TextSize', exampleImage, 64);
DrawFormattedText(exampleImage, 'Hello World', 'center', 'center', [0 255 0]);

% 이제 exampleImage에는 gloperator를 적용해 undistortion하고 스케일링할
% "왜곡된" 큰 이미지가 들어 있습니다. 적용하면 undistortedImage에 새로
% 보정된 이미지가 담깁니다:
undistortedImage = Screen('TransformTexture', exampleImage, gloperator, [], undistortedImage);

% undistorted 이미지를 온스크린 창에 그립니다:
Screen('DrawTexture', w, undistortedImage);

% 화면에 표시합니다:
Screen('Flip', w);

% 키 입력을 기다립니다:
KbStrokeWait;

% 모든 창을 닫고 리소스를 해제합니다:
sca;

return;
