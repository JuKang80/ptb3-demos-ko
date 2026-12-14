function MovingLineDemo(xv, twolines, screenid)
% MovingLineDemo([xv=10][, twolines=0][, screenid=max])
%
% 화면에 세로선 두 개(또는 한 개)를 왼쪽에서 오른쪽으로 가로질러 이동시키는
% 애니메이션을 끝없이 반복해서 보여 줍니다.
%
% 선택 인자 'xv'는 한 번 다시 그릴 때(redraw cycle) 선이 이동하는 속도를
% 픽셀 단위로 정합니다. 기본값은 redraw cycle당 10픽셀입니다.
%
% 선택 인자 'twolines'는 선 한 개를 그릴지 두 개 한 쌍을 그릴지 선택합니다.
% 기본값은 twolines==0, 즉 선 한 개만 그립니다.
%
% 선택 인자 'screenid'는 표시에 사용할 디스플레이 화면을 선택합니다.
% 다중 디스플레이 환경에서는 기본적으로 보조 디스플레이(secondary display)를 사용합니다.
%
% 마우스 오른쪽 버튼을 누르고 있으면 애니메이션이 일시정지됩니다. 왼쪽
% 마우스 버튼을 누르면 데모가 종료됩니다.
%
% 선은 화면 맨 위의 검은색에서 시작해 맨 아래의 흰색으로 끝나는
% 그레이스케일 그라디언트(greyscale gradient)를 보여 줍니다. 두 선은 'xv'
% 픽셀만큼 떨어져 있습니다.
%
% 이 단순한 애니메이션의 목적은 CRT 모니터와 TFT 평판 디스플레이가
% 움직이는 자극(moving stimulus)을 표시하는 방식의 차이를 보여 주는 것입니다.
% 디스플레이 기술 때문에 생기는 아티팩트(artifact)와 시각계의 지각 효과
% 때문에 생기는 아티팩트를 모두 확인할 수 있습니다.
%
% 응답 시간이 빠른 임펄스형(impulse-type) 디스플레이인 정상 CRT 모니터에서는
% 날카롭고 분명하게 분리된 두 선 한 쌍이 움직이는 것을 볼 수 있습니다.
% 반면 응답 지연(latency)이 크고 홀드형(hold-type) 디스플레이 원리로 동작하는
% LCD 디스플레이에서는 선 쌍이 눈에 띄게 "번지거나(smear)" "흐려지며(blur)",
% 어쩌면 뚜렷한 두 선으로 보이지 않을 수도 있습니다. 이는 디스플레이 기술의
% 기술적 한계와, 홀드형 디스플레이가 특정 유형의 움직이는 자극을 추적할 때
% 생기는 순추적 눈 운동(smooth pursuit eye movement) 사이의 "나쁜" 상호작용
% 때문입니다.
%

% History:
% 7/28/8 mk Written.

lw = 1;

% PTB-3에서 실행 중인지 확인하고 기본값을 설정합니다:
PsychDefaultSetup(1);

% 기본적으로 redraw cycle당 가로 1픽셀의 이동 속도를 사용합니다:
if nargin < 1 
    xv = [];
end

if isempty(xv)
    xv = 10;
end

if nargin < 2
    twolines = [];
end

if isempty(twolines)
    twolines = 0;
end

% 다중 디스플레이 환경에서는 기본적으로 보조 디스플레이를 선택합니다:
if nargin < 3
    screenid = max(Screen('Screens'));
end

% 검은색 배경으로 창을 열고, 창 크기와 redraw 간격을 조회한 다음,
% 수직 동기(vertical retrace)에 맞추기 위해 최초 Flip을 수행합니다:
PsychImaging('PrepareConfiguration');
% 연결된 VR HMD가 있으면 그 위에서 열도록 시도하고, 없으면 일반
% 디스플레이를 사용합니다:
hmd = PsychVRHMD('AutoSetupHMD', 'Monoscopic', 'TimingSupport TimestampingSupport');
win = PsychImaging('OpenWindow', screenid, 128);
[w, h] = Screen('WindowSize', win);
ifi = Screen('GetFlipInterval', win);

HideCursor(screenid);

vbl=Screen('Flip', win);

% 기본값을 초기화합니다:
x=0;
button = 0;

% 왼쪽 마우스 버튼을 누를 때까지 반복 실행합니다:
while ~button(1)
    % 마우스 상태를 조회합니다:
    [~, ~, button] = GetMouse;

    % 오른쪽 마우스 버튼이 눌려 있지 않으면 선 쌍을 'xv'만큼 이동시킵니다.
    % 오른쪽 버튼을 누르고 있으면 애니메이션이 일시정지됩니다:
    if button(2)==0
        x=mod(x+xv, w);
    end

    if ~isempty(hmd) && KbCheck
        KbReleaseWait;
        PsychVRHMD('SetLowPersistence', hmd, 1 - PsychVRHMD('SetLowPersistence', hmd));
    end

    % 세로 방향 밝기 그라디언트를 쉽게 정의할 수 있도록 'DrawLines'를
    % 사용합니다:
    Screen('DrawLines', win, [x, x ; 0, h], lw, [0, 255; 0, 255; 0, 255]);
    if twolines
        Screen('DrawLines', win, [x+xv, x+xv ; 0, h], lw, [0, 255; 0, 255; 0, 255]);
    end

    % 'vbl' 기반 타이밍을 사용해 프레임 건너뜀 감지기가 정확하게 동작하고
    % 건너뛴 프레임이 있을 수 있다는 알림을 받도록 합니다. 이렇게 하면
    % 체감되는 끊김이 타이밍 문제에서 오는지, 아니면 디스플레이나 지각
    % 때문에 생기는지 확인할 수 있습니다:
    vbl=Screen('Flip', win,vbl+ifi/2);
end

ShowCursor(screenid);

% 작업을 마쳤습니다. 창을 닫고 종료합니다:
sca;
return;
