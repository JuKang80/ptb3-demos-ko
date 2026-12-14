function PsychRTBoxDemo
% RTBox 반응시간 측정 박스(RTBox reaction time box)의 기본 사용법과 기능을
% 시연합니다.
%
% 사용법: PsychRTBoxDemo
%
% 이 데모는 "USTC - RTBox" 반응시간 측정 박스를 제어하고 사용하는
% PsychRTBox 함수의 기본 사용법을 보여 줍니다. RTBox는 피험자로부터
% 높은 타이밍 정확도로 반응을 수집할 수 있는 반응 버튼 박스입니다.
%
% 컴퓨터의 USB 포트 중 하나에 호환되는 박스가 연결되어 있어야 하며,
% FTDI Serial-Over-USB 드라이버가 컴퓨터에 올바르게 설치·설정되어 있어야
% 합니다. 그렇지 않으면 데모가 시작되지 않습니다.
%
% 여기서는 가장 기본적인 매개변수 설정으로 박스의 가장 기본적인 동작만
% 시연해 첫걸음을 뗄 수 있게 합니다. 더 고급 기능에 대한 자세한 소개는
% 다른 데모에서 다룹니다.
%
% 먼저 실시간 버튼 상태 조회의 기본 사항을 시험하고 보여 줍니다.
% 그다음에는 가짜 반응시간 실험을 4개 trial 동안 실행합니다. 삐 소리가
% 들리면 박스의 버튼을 최대한 빠르게 눌러야 하며, 이때 반응시간이
% 측정됩니다. 버튼 이벤트의 타임스탬프를 세션 종료 후에 가져오는
% post-hoc 방식을 보여 줍니다. 이 방법은 빠르고 정확하지만 세션이 끝난
% 뒤에야 결과를 얻을 수 있어, 일부 사용자에게는 프로그래밍 방식이 다소
% 어색하게 느껴질 수 있습니다.
%
% 그런 다음 같은 반응시간 실험을 다시 실행하되, 이번에는 각 trial의 실험
% 세션 중에 버튼 타임스탬프를 "실시간(live)"으로 가져오는 다른 방식을
% 사용합니다. 이 방법 역시 정확하지만, 각 trial마다 약 0.5초가 걸리는
% 보정(calibration) 절차가 필요하므로 각 trial의 진행이 조금 느려집니다.
%
% 모든 명령과 그 밖의 명령에 대한 자세한 설명은 PsychRTBox 드라이버의
% 온라인 도움말 "help PsychRTBox"를 참고하세요.
%

% History:
% 02/15/09  mk  Initial version written.

% Psychtoolbox가 제대로 설치되어 있나요?
AssertOpenGL;

% 컴퓨터의 USB 포트에 연결된 첫 번째 RTBox에 대한 연결을 엽니다.
% serial-over-usb 포트를 모두 검색해 호환되는 장치를 찾는 방식으로
% 박스를 찾습니다. 드라이버를 초기화하고 박스에 대한 고유한 장치
% 핸들 'rtbox'를 반환합니다:
rtbox = PsychRTBox('Open');

% 박스는 연결이 열리면 곧바로 버튼 반응과 그 밖의 외부 트리거 이벤트를
% 기록하기 시작해 내부 event buffer에 저장합니다. 따라서 작성한 코드에서
% 나중에 원하는 시점에 해당 타임스탬프와 함께 이벤트를 가져올 수
% 있습니다. 기본적으로 박스는 버튼 누름만 보고하며, 버튼을 놓는 동작이나
% light- 또는 TTL 트리거 입력의 외부 트리거 신호는 보고하지 않습니다.
% 추가 이벤트를 보고하도록 활성화하려면
% PsychRTBox('Enable', rtbox, eventname);으로 보고할 이벤트를 선택할 수
% 있습니다.
%
% 예를 들어, 다음과 같이 하면...
% PsychRTBox('Enable', rtbox, 'pulse');
% ...TTL 입력 펄스 트리거 신호도 함께 보고하도록 활성화됩니다.
%
% 다음과 같이 하면...
% PsychRTBox('Enable', rtbox, 'release');
% ...버튼을 놓는 동작도 함께 보고하도록 활성화됩니다.
%
% 선택한 이벤트의 보고는 PsychRTBox('Disable')로 비활성화할 수 있습니다.
%
% 예를 들어, 다음과 같이 하면...
% PsychRTBox('Disable', rtbox, 'press');
% ...버튼 누름 동작의 보고가 비활성화됩니다.
%
% 여러 이벤트를 한 번에 설정할 수도 있습니다. 예:
% PsychRTBox('Enable', rtbox,{'release', 'pulse'});
%
% 어쨌든 지금은 기본 press 이벤트만으로 충분하므로 그대로 사용합니다...


% 참고로, 스크립트에서 한 번에 하나의 RTBox 장치만 사용한다면 모든
% PsychRTBox 함수에 'rtbox' 핸들을 일일이 전달할 필요는 없습니다.
% 핸들 대신 인자를 생략하거나 기본 인자 []를 전달해도 됩니다. 그 경우
% 드라이버는 처음 열린 RTBox를 조작하려는 것으로 가정합니다. 예를 들어
% 처음 열린 RTBox에만 접근한다면 PsychRTBox('GetBoxInfo');는
% PsychRTBox('GetBoxInfo', []);와 같고, PsychRTBox('GetBoxInfo', rtbox);와도
% 같습니다.
%
% 하지만 깔끔한 코드를 위해 깔끔한 코드를 쓰자는 마음으로, 좋은 코딩
% 스타일을 보여 주기 위해 여기서는 'rtbox' 핸들을 전달하겠습니다 ;-)

% 반환된 구조체 'boxinfo'에 모든 박스 설정을 조회해 출력합니다:
boxinfo = PsychRTBox('BoxInfo', rtbox);
disp(boxinfo);

% 버튼을 하나 이상 누를 때까지 기다립니다:
fprintf('\n\nPlease press any button on the box.\n');
PsychRTBox('WaitButtonDown', rtbox);

% 실시간 버튼 상태 조회를 시험합니다. 이는 키보드의 KbCheck에 해당하는
% 기능으로, 박스 버튼의 현재 상태를 조회합니다. 이 방식은 간단하지만
% USB 버스를 통한 실시간 버튼 상태 조회에 약간의 지연이 있으므로
% 타이밍이 아주 정확하지는 않습니다:

% 모든 버튼에서 손을 뗄 때까지 기다립니다:
fprintf('Please release all buttons on the box.\n');
PsychRTBox('WaitButtonUp', rtbox);

% 이 루프는 모든 버튼을 동시에 누를 때까지 버튼 4개의 상태를 무한히
% 반복해서 보여 줍니다:
while 1
    % 4개 원소로 이루어진 버튼 상태 벡터 bState를 가져옵니다. 각 원소는
    % 박스의 버튼 하나에 해당하며, 1은 버튼 눌림, 0은 버튼 놓음을
    % 뜻합니다:
    bState = PsychRTBox('ButtonDown', rtbox);
    clc;
    fprintf('Press and release buttons randomly. I will report buttonstate,\nuntil you press all 4 buttons simultaneously.\n');
    fprintf('ButtonState is '); disp(bState);
    
    if all(bState)
        % 모든 버튼이 눌렸습니다. 루프에서 빠져나갑니다.
        break;
    end
end

drawnow;

% 모든 버튼에서 손을 뗄 때까지 기다립니다:
fprintf('\n\nPlease release all buttons on the box.\n');
PsychRTBox('WaitButtonUp', rtbox);

fprintf('Thanks!\n\n');

% 이제 버튼 반응을 정확한 타임스탬프와 함께 수집하는 방법을 보여 주기
% 위한 간단한 가짜 반응시간(RT) 실험을 진행합니다:
%
% 아주 최소한으로 구성된 실험입니다. 루프 안에서 피험자는 삐 소리가
% 들리자마자 박스의 버튼을 최대한 빠르게 눌러야 합니다. 간단함을 위해
% 소리 생성에는 Beeper() 함수를 사용합니다. 단순하기는 하지만 실제
% 청각 RT 연구에서 이렇게 하지는 않습니다! 실제 연구에서는 고품질
% 사운드와 정확하고 믿을 수 있는 타이밍에 최적화된 PsychPortAudio
% 사운드 드라이버를 사용해야 합니다(자세한 내용은 help PsychPortAudio
% 참고). 하지만 여기서는 소리 관련 사항으로 주의를 분산시키고 싶지
% 않으므로 단순한 해결책을 택합니다.

% 박스의 반응 수집과 기록을 시작합니다.
% 연결을 연 뒤에는 박스가 이미 "시작된" 상태이므로 여기서 꼭 필요하지는
% 않지만, 사용해도 문제는 없습니다. 박스가 이미 시작된 상태라면 이
% 명령은 자동으로 무시됩니다:
PsychRTBox('Start', rtbox);

tBeep = [];
t = [];
b = [];

% 4개 trial을 실행합니다:
for trial = 1:4
    % Matlab 창을 지웁니다:
    clc;
    
    % "주의 집중" 신호를 줍니다:
    fprintf('Ready? Push a button on the box as fast as possible when you hear the beep noise.\n');
    drawnow;
    WaitSecs(2);
    
    % 이제 이전 trial이나 다른 활동에서 남은 버튼 누름 이벤트를 없애기
    % 위해 RTBox의 입력 버퍼를 비웁니다:
    PsychRTBox('Clear', rtbox);
    
    % 이제부터 박스는 반응을 기다리며 내부 버퍼에 기록해 두었다가 나중에
    % 가져올 수 있게 합니다...
    
    % 0~3초 구간 안에서 임의의 시간만큼 기다립니다. 기다린 뒤 tOnset
    % 타임스탬프를 기록합니다. 여기서는 간단함을 위해 tOnset을 자극 제시
    % 시점(stimulus onset time)으로 정의합니다:
    tOnset = WaitSecs(rand * 3);
    
    % 표준화된 삐 소리를 냅니다. 보통은 정확한 타이밍을 위해 여기서
    % PsychPortAudio 드라이버를 사용합니다:
    Beeper(400, 0.8, 0.15);
    
    % 이제 박스로부터 버튼 반응이 들어올 때까지 기다리되, 영원히
    % 기다리지는 않습니다. 정확히 버튼 반응 하나가 들어오거나(함수에서의
    % 1), 반응 여부와 관계없이 5초가 지나면 기다림을 멈춥니다. 함수는
    % 'tPress'와 'evt'를 반환하며, 5초 안에 버튼이 눌리지 않으면 둘 다
    % 비어 있고(즉 == []), 버튼이 눌렸으면 'evt'에 버튼 id가, 'tPress'에
    % 버튼이 눌린 시각의 타임스탬프(초)가 들어 있습니다.
    % 'tPress'는 GetSecs 시간이 아니라 박스에 내장된 시계의 시간으로
    % 표현된다는 점에 유의하세요! 따라서 위의 tOnset 타임스탬프와 여기의
    % tPress 타임스탬프를 직접 비교할 수 없습니다. 이를 비교하는 방법은
    % 아래 코드에서 예제로 보여 줍니다...
    [tPress, evt] = PsychRTBox('BoxSecs', rtbox, 5, [], 1);
    
    % 이 trial의 결과를 저장합니다:
    if isempty(evt)
        fprintf('No response given within 5 seconds :-( Invalid trial.\n');
        WaitSecs(5);
    else
        fprintf('Good boy!\n');
        WaitSecs(3);
        t(end+1) = tPress; %#ok<AGROW>
        b(end+1) = evt; %#ok<AGROW>
        tBeep(end+1) = tOnset; %#ok<AGROW>
    end
    
    % 다음 trial...
end

% 실험이 끝났습니다. post-hoc으로 RT를 계산할 수 있도록 버튼
% 타임스탬프(벡터 't'에 저장됨)를 일반 컴퓨터의 GetSecs 시간으로
% 변환하려고 합니다. 이는 다음 매핑 함수로 수행합니다. 먼저 약간의
% 보정을 수행한 뒤 't'의 타임스탬프를 컴퓨터 타임스탬프로 변환해 벡터
% 'tResponse'로 반환합니다. 이 함수는 박스의 반응 수집을 중단시키므로
% 'Start' 메서드를 다시 호출해야 합니다. 최고의 정확도를 얻으려면 실험
% 세션당 반응 수집이 모두 끝난 시점에 한 번만 호출해야 합니다:
tResponse = PsychRTBox('BoxsecsToGetsecs', rtbox, t);

% RT를 계산합니다:
RT = tResponse - tBeep;

% 모든 trial의 결과를 표시합니다:
for i = 1:length(RT)
    fprintf('In trial %i: Button %s pressed. RT = %f msecs.\n', i, char(b(i)), RT(i) * 1000);
end

% 열려 있는 모든 박스로의 연결을 닫습니다. 즉, 여기서는 우리 박스 하나만
% 닫는 셈입니다 ;-) 드라이버도 함께 종료됩니다. PsychRTBox('Close', rtbox);를
% 호출했다면 사용을 위해 여러 박스가 열려 있는 경우 'rtbox' 박스와의
% 연결만 닫혔을 것입니다:
PsychRTBox('CloseAll');

fprintf('Experiment I Done.\n\n');


% 이제 버튼 타임스탬프 수집의 두 번째 방식을 보여 줍니다.
% 이번에는 실험 도중에 이미 컴퓨터의 GetSecs 시계 시간으로 타임스탬프를
% 가져옵니다. 이 방식은 타임스탬프를 즉시 활용할 수 있다는 장점이
% 있습니다. 단점은 위 예제와 같은 정확도를 얻기 위해 드라이버가 시계
% 동기화(clock synchronization) 절차를 자주 수행해야 한다는 것입니다.
% 이 예제에서는 각 새 trial의 시작 시점에 수행합니다. 따라서 각 trial이
% 약 0.5초 더 길어집니다. 또한 실험 시작 시점에 약 60초가 걸리는 초기
% 보정 절차가 필요합니다.

% 박스를 다시 엽니다:
rtbox = PsychRTBox('Open');

% 특별한 시계 보정 절차를 수행합니다. 약 60초가 걸립니다.
% 원한다면 PsychRTBox('ClockRatio', rtbox, 30);을 호출해 30초처럼 다른
% 기간을 선택할 수 있습니다. 다만 보정 기간이 짧을수록 타임스탬프의
% 정확도는 떨어집니다...
PsychRTBox('ClockRatio', rtbox);

% 모든 버튼에서 손을 뗄 때까지 기다립니다:
clc;
fprintf('\n\nPlease release all buttons on the box.\n');
PsychRTBox('WaitButtonUp', rtbox);

tBeep = [];
t = [];
b = [];

% 4개 trial을 실행합니다:
for trial = 1:4
    % Matlab 창을 지웁니다:
    clc;
    
    % "주의 집중" 신호를 줍니다:
    fprintf('Ready? Push a button on the box as fast as possible when you hear the beep noise.\n');
    drawnow;
    WaitSecs(2);
    
    % 이제 이전 trial이나 다른 활동에서 남은 버튼 누름 이벤트를 없애기
    % 위해 RTBox의 입력 버퍼를 비웁니다. 추가로 선택적 syncClocks
    % 플래그를 1로 설정합니다. 그러면 타임스탬프의 정확도를 최적화하기
    % 위해 컴퓨터와 박스의 시계를 다시 동기화합니다. 이 절차에는 약
    % 0.5초가 더 걸립니다.
    PsychRTBox('Clear', rtbox, 1);
    
    % 이제부터 박스는 반응을 기다리며 내부 버퍼에 기록해 두었다가 나중에
    % 가져올 수 있게 합니다...
    
    % 0~3초 구간 안에서 임의의 시간만큼 기다립니다. 기다린 뒤 tOnset
    % 타임스탬프를 기록합니다. 여기서는 간단함을 위해 tOnset을 자극 제시
    % 시점(stimulus onset time)으로 정의합니다:
    tOnset = WaitSecs(rand * 3);
    
    % 표준화된 삐 소리를 냅니다. 보통은 정확한 타이밍을 위해 여기서
    % PsychPortAudio 드라이버를 사용합니다:
    Beeper(400, 0.8, 0.15);
    
    % 이제 박스로부터 버튼 반응이 들어올 때까지 기다리되, 영원히
    % 기다리지는 않습니다. 정확히 버튼 반응 하나가 들어오거나(함수에서의
    % 1), 반응 여부와 관계없이 5초가 지나면 기다림을 멈춥니다. 함수는
    % 'tResponse'와 'evt'를 반환하며, 5초 안에 버튼이 눌리지 않으면 둘 다
    % 비어 있고(즉 == []), 버튼이 눌렸으면 'evt'에 버튼 id가, 'tPress'에
    % 버튼이 눌린 시각의 타임스탬프(초)가 들어 있습니다.
    % 이번에는 'tPress'가 GetSecs 시간 단위로 표현된다는 점에 유의하세요.
    % 따라서 위의 tOnset 타임스탬프와 여기의 tPress 타임스탬프를 직접
    % 비교할 수 있습니다.
    % 재미로, 선택적 반환 인자 'tBox'에 박스 시계 시간도 함께 반환되어
    % 나중에 tBox 시간을 post-hoc으로 GetSecs 시간으로 다시 매핑할 수
    % 있습니다. 여기서는 그럴 필요가 없지만, 가능하다는 것을 보여 주기
    % 위해서입니다.
    [tResponse, evt, tBox] = PsychRTBox('GetSecs', rtbox, 5, [], 1);
    
    % 이 trial의 결과를 저장합니다:
    if isempty(evt)
        fprintf('No response given within 5 seconds :-( Invalid trial.\n');
        WaitSecs(5);
    else        
        % 이번에는 RT를 즉시 계산합니다:
        RT = tResponse - tOnset;
        fprintf('In trial %i: Button %s pressed. RT = %f msecs.\n', trial, char(evt), RT * 1000);
        WaitSecs(3);
        t(end+1) = tBox; %#ok<AGROW>
        b(end+1) = evt; %#ok<AGROW>
        tBeep(end+1) = tOnset; %#ok<AGROW>
    end
    
    % 다음 trial...
end

% 실험이 끝났습니다. 원한다면 박스 시계 타임스탬프를 컴퓨터
% 타임스탬프로 post-hoc으로 다시 매핑할 수도 있지만, trial 루프 안에서
% 이미 PsychRTBox('GetSecs') 함수를 통해 "실시간"으로 처리했기 때문에
% 여기서는 할 필요가 없습니다...
tResponse = PsychRTBox('BoxsecsToGetsecs', rtbox, t);

% RT를 계산합니다:
RT = tResponse - tBeep;

clc;

% 모든 trial의 결과를 표시합니다:
for i = 1:length(RT)
    fprintf('In trial %i: Button %s pressed. RT = %f msecs.\n', i, char(b(i)), RT(i) * 1000);
end

% 열려 있는 모든 박스로의 연결을 닫습니다. 즉, 여기서는 우리 박스 하나만
% 닫는 셈입니다 ;-) 드라이버도 함께 종료됩니다. PsychRTBox('Close', rtbox);를
% 호출했다면 사용을 위해 여러 박스가 열려 있는 경우 'rtbox' 박스와의
% 연결만 닫혔을 것입니다:
PsychRTBox('CloseAll');

fprintf('\nExperiment II Done. Bye!\n\n');

return;
