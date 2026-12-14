function DriftDemo3(cyclespersecond, p)
% function DriftDemo3([cyclespersecond=1][, p=32])
%
% 새로운 Screen('DrawTexture') 명령으로 움직이는 격자(grating)를 표시합니다.
% OpenGL Psychtoolbox에서는 Screen('DrawTexture')가 Screen('CopyWindow')를
% 대체합니다. 이 데모는 60초가 지나거나 사용자가 키를 누르면 멈춥니다.
%
% 이 데모는 격자 texture 하나만 사용해 최소한의 코드와 복잡도로 온라인
% 애니메이션 격자를 그리는 방법을 보여줍니다. 다만 픽셀 단위 격자의 공간
% 주기가 패턴 전체 크기를 나머지 없이 나누어야 하고, 격자의 픽셀 크기가
% 2의 거듭제곱(예: 256, 512, 1024)이어야 한다는 제약이 있습니다. 임의의
% 격자 크기와 마스크된 격자까지 허용하는 더 복잡하지만 더 일반적인 해법은
% DriftDemo2를 참고하세요. 최신 그래픽 하드웨어에서만 동작하는 매우 빠르고
% 효율적인 방법은 DriftDemo4를 참고하세요.
%
% 정적인 사인 격자 texture 하나를 만듭니다. 이 texture는 가로와 세로가
% 모두 2의 거듭제곱인 power-of-two texture입니다.
%
% 이런 texture는 특별한 스크롤 모드로 그릴 수 있습니다. 마치 각 방향으로
% 무한히 확장되어 texture 이미지의 패턴을 각 방향으로 주기적으로 반복하는
% 것처럼 보이게 합니다.
%
% 연속되는 각 프레임에서 texture 크기만큼의 직사각형 영역을 사인 texture에서
% 잘라 화면에 그립니다. 이 영역, 즉 Screen('DrawTexture') 명령의 'srcRect'는
% 매 프레임 이동합니다. 그래픽 하드웨어가 우리의 특별한 texture를 각 방향으로
% 무한히 반복되는 것처럼 보이게 하므로, 움직이는 격자라는 인상을 만듭니다.
%
% 매개변수:
%
% cyclespersecond = 격자의 속도(초당 사이클 수).
% p = 격자의 공간 주기(픽셀).
%
% CopyWindow 대 DrawTexture:
%
% OS 9 Psychtoolbox에서는 시간이 중요한 모든 이미지 표시, 특히 애니메이션
% 자극의 영화 프레임 표시에 Screen('CopyWindow')를 사용했습니다. 반대로
% Screen('DrawTexture')는 모든 그래픽 요소를 표시하는 데 쓰는 것이 아니라
% MATLAB 행렬을 표시하는 데에만 사용해야 합니다. 선, 직사각형, 타원 같은
% 다른 모든 그래픽 요소는 애니메이션 전에 offscreen 창에 렌더링하는 대신
% 애니메이션 중에 디스플레이 창에 직접 그리는 것을 권장합니다.
% 
% see also: PsychDemos, MovieDemo, DriftDemo, DriftDemo2

% HISTORY
%  5/5/06    mk     Adapted from DriftDemoOSX2.m 
%  2/28/09   mk     Updated with small enhancements + additional comments.

if nargin < 1
    cyclespersecond = [];
end

if isempty(cyclespersecond)
    % 격자의 기본 속도(초당 사이클 수):
    cyclespersecond=1;
end;

if nargin < 2
    % 격자의 기본 공간 주기:
    p=32;
end;

movieDurationSecs=60;   % 60초가 지나면 데모를 중단합니다.
visiblesize=512;        % 격자 이미지의 크기입니다. 2의 거듭제곱이어야 합니다.

if rem(visiblesize, p)~=0
  error('Period p must divide default visiblesize of 512 pixels without remainder for this demo to work!');
end;

% 이 스크립트는 OpenGL 기반 Psychtoolbox 버전에서만 제공되는 Psychtoolbox
% 명령을 호출합니다. OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
% 실행하면 AssertOpenGL 명령이 오류 메시지를 출력합니다.
AssertOpenGL;

% 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
% 정의상 Screen 0은 메뉴 막대가 있는 디스플레이입니다. 모니터가 두 대
% 연결된 경우 메뉴 막대가 없는 모니터를 자극 표시에 사용하는 경우가
% 많습니다. 디스플레이 번호가 가장 큰 화면을 고르는 것이 자극을 어디에
% 표시할지에 대한 가장 좋은 추측입니다.
screens=Screen('Screens');
screenNumber=max(screens);

% 흰색과 검정에 해당하는 색상 값을 찾습니다. 보통 검정은 항상 0이고
% 흰색은 255이지만, PsychImaging() 명령으로 고정밀 framebuffer 모드 중
% 하나가 활성화되면 이 규칙이 성립하지 않으므로, WhiteIndex와 BlackIndex
% 함수로 실제 값을 조회합니다:
white=WhiteIndex(screenNumber);
black=BlackIndex(screenNumber);

% 일부 그래픽 카드에서 roundoff artifact를 피하기 위해 회색을 정수로
% 반올림합니다:
gray=round((white+black)/2);

% 이렇게 하면 부동소수점 framebuffer에서도 잘 정의된 회색을 얻을 수
% 있습니다. 이 데모에서는 엄밀히 필요하지는 않습니다:
if gray == white
    gray=white / 2;
end

% 주어진 흰색과 회색 값에 대한 대비 증가분('inc') 범위입니다:
inc=white-gray;

% double-buffered 전체 화면 창을 열고, 배경 지우기 색상으로 회색 배경을
% front 및 back buffer에 그립니다:
w = Screen('OpenWindow',screenNumber, gray);

% 격자의 매개변수를 계산합니다:
f=1/p;
fr=f*2*pi;    % 라디안 단위의 주파수.

% 정적인 1-D 격자 이미지 하나를 만듭니다.
% 격자 전체를 정의하는 데에는 한 줄, 즉 높이가 1픽셀인 texture만
% 있으면 됩니다! 아래 'DrawTexture' 호출에서 'srcRect'가 그보다
% "height"가 크면(예: visibleSize >> 1), GPU가 픽셀 행을 자동으로
% 복제합니다. 이렇게 높이가 1픽셀이면 메모리와 메모리 대역폭을 아껴
% 일부 GPU에서 더 빠를 수 있습니다.
x=meshgrid(0:visiblesize-1, 1);
grating=gray + inc*cos(fr*x);

% 격자를 texture에 저장합니다. 'enforcepot' 플래그를 1로 설정해 특별한
% 스크롤 가능한 power-of-two texture를 원한다고 Psychtoolbox에 알립니다:
gratingtex=Screen('MakeTexture', w, grating, [], 1);

% 모니터 리프레시 간격을 조회합니다:
ifi=Screen('GetFlipInterval', w);    
waitframes = 1;
waitduration = waitframes * ifi;

% 요청한 격자 속도(초당 사이클 수)를 주어진 waitduration을 가정해
% "프레임당 픽셀 수" 이동 값으로 변환합니다. 다시 그릴 때마다 srcRect를
% 이동할 픽셀 수입니다:
shiftperframe= cyclespersecond * p * waitduration;

% VBL에 동기화하고 "WaitBlanking" 에뮬레이션에 쓸 초기 VBL-Timestamp를
% 얻기 위해 초기 Flip을 수행합니다:
vbl=Screen('Flip', w);

% 사용자가 키 입력으로 중단하지 않으면 최대 'movieDurationSecs'초 동안
% 실행합니다.
vblendtime = vbl + movieDurationSecs;
xoffset=0;

% 애니메이션 루프:
while(vbl < vblendtime)
   % 프레임당 "shiftperframe" 픽셀만큼 격자를 이동합니다:
   xoffset = xoffset + shiftperframe;

   % texture에서 적절히 이동된 직사각형 영역을 잘라내는 이동된 srcRect를
   % 정의합니다:
   srcRect=[xoffset 0 xoffset + visiblesize visiblesize];

   % 격자 texture를 그립니다. 'srcRect' 하위 영역만 표시하고 texture는
   % onscreen 창 중앙에 자동으로 배치합니다:
   Screen('DrawTexture', w, gratingtex, srcRect);

   % 마지막으로 다시 그린 뒤 'waitframes'번의 모니터 리프레시 간격을
   % 기다렸다가 Flip합니다.
   vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);

   % 아무 키나 누르면 데모를 중단합니다:
   if KbCheck
      break;
   end;
end;

% onscreen 창과 offscreen 창을 닫는 같은 명령이 texture도 닫습니다.
sca;

% 잘 했습니다!
return;
