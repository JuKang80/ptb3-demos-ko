function DatarecordingFromSerialPortDemo(maxReadQuantum, lineTerminator, sampleFreq, baudRate, portSpec, specialSettings)
% 직렬 포트에서 비동기 데이터 수집 및 타임스탬프 기록을 위한 템플릿입니다.
%
% DatarecordingFromSerialPortDemo([maxReadQuantum=15][, lineTerminator=10][, sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])
%
% 이 데모는 직렬 포트나 USB-직렬 변환기에 연결된 외부 장치에서 데이터를
% 효율적으로 기록하는 방법을 보여 줍니다. 장치는 최대 'maxReadQuantum'
% 바이트 크기의 패킷으로 데이터를 스트리밍하며, 각 패킷은 특수 ASCII 또는
% 바이트 코드 'lineTerminator'로 끝나고, 패킷은 'sampleFreq' Hz의 속도로
% 스트리밍된다고 가정합니다. 전형적인 대상은 직렬 포트 데이터 수집 장치나
% 아이트래커입니다.
%
% 이 데모는 처음 발견된 직렬 포트에 연결하거나, 선택적으로 'portSpec'
% 매개변수(예: 'COM5')로 지정된 포트에 연결합니다. 'baudRate' Baud의
% 전송 속도로 연결하며, 기본적으로 흐름 제어 없음, 데이터 비트 8개,
% 정지 비트 1개, 패리티 없음이지만, 선택적 'specialSettings' 문자열로
% 임의의 설정을 할 수 있습니다(가능한 매개변수는 IOPort OpenSerialPort
% 온라인 도움말 참고).
%
% 그런 다음 중단 없는 최대 1시간 분량의 녹음을 위한 수신 버퍼 공간을
% 할당하고, 백그라운드 데이터 녹음을 시작합니다.
%
% 데이터 패킷은 여기 메인 while 루프에서처럼 실시간으로 읽거나 세션 종료 후
% 오프라인으로 읽을 수 있습니다. 각 패킷은 크기가 'maxReadQuantum' 바이트가
% 되도록 채워집니다(짧은 패킷에는 0이 추가됨). 각 패킷에는 패킷의 첫 번째
% 바이트가 수신된 시각의 GetSecs() 타임스탬프가 함께 제공됩니다.
%
% 물론 이 데모의 코드를 이해하고 필요에 맞게 사용자화해야 합니다. 어떤
% 이상한 장치를 연결할지는 우리도 모르지만, 기본 매개변수 설정은
% 아이트래커 같은 일부 단순한 장치에서 동작할 수 있습니다.
%
% 정확한 타임스탬프와 낮은 지연으로 데이터를 수신하려면 직렬 포트를
% 올바르게 설정해야 합니다. 이 주제에 관한 Psychtoolbox 포럼 게시물을
% 검색해 보세요(예: 메시지 9873).
%

% History:
% 18.8.09  mk  Written.

% joker 변수: 무시하세요! MK의 내부 테스트 전용입니다:
joker = '';

%joker = 'Lenient';

% maxReadQuantum가 제공되었나요?
if ~exist('maxReadQuantum', 'var')
    maxReadQuantum = [];
end

if isempty(maxReadQuantum)
    % 단일 데이터 패킷은 종료 바이트를 포함해 15바이트를 넘지 않는다고
    % 가정합니다:
    maxReadQuantum = 15;
end

% lineTerminator가 제공되었나요?
if ~exist('lineTerminator', 'var')
    lineTerminator = [];
end

if isempty(lineTerminator)
    % ASCII 코드 10, 즉 LF, NL, 개행/줄바꿈을 기본값으로 합니다:
    lineTerminator = 10;
end

% sampleFreq가 제공되었나요?
if ~exist('sampleFreq', 'var')
    sampleFreq = [];
end

if isempty(sampleFreq)
    % 들어오는 데이터 패킷의 예상 샘플링 주파수로 120 Hz를 선택합니다:
    sampleFreq = 120;
end

% Baudrate가 제공되었나요?
if ~exist('baudRate', 'var')
    baudRate = [];
end

if isempty(baudRate)
    % 115.2 KBaud라는 낙관적인 기본값을 선택합니다:
    baudRate = 115200;
end

% 직렬 포트 사양이 제공되었나요?
if ~exist('portSpec', 'var')
    portSpec = [];
end

if isempty(portSpec)
    % 적합한 직렬 포트를 자동으로 감지해 봅니다:
    portSpec = FindSerialPort([], 1);
end

% 직렬 specialSettings가 제공되었나요?
if ~exist('specialSettings', 'var')
    % 비어 있는 값, 즉 "기본값 사용"으로 설정합니다. 기본값은 8-N-1
    % 인코딩, 흐름 제어 없음입니다...
    specialSettings = [];
end

% 예상 sampleFreq Hz로 들어오며 각 패킷 크기가 최대 maxReadQuantum
% 바이트인 데이터 패킷 1시간 분량을 위한 최대 입력 버퍼 크기를
% 계산합니다:
InputBufferSize = maxReadQuantum * sampleFreq * 3600;

% 바이트 간 읽기 타임아웃을 15초 또는 주어진 sampleFreq 샘플링 주파수에서
% 연속 데이터 패킷 사이의 예상 시간의 10배 중 더 큰 값으로 지정합니다.
% 이보다 높거나 낮게 설정할 수 있지만 합리적인 출발점입니다. 코드와 장치가
% 스트리밍을 시작할 시간을 주면서, 연결에 문제가 생겼을 때 스크립트가
% 15초 이상 멈춰 있지 않도록 해 줍니다:
readTimeout = max(10 * 1/sampleFreq, 15);

% HACK: 최대 타임아웃을 21초로 제한합니다. 적어도 OS/X 10.4.11에는 세션
% 종료 시 타임아웃 값이 21초보다 높게 설정되어 있으면 드라이버가 멈출 수
% 있는 버그가 있는 것으로 보이므로 Macintosh 컴퓨터에서 필요합니다!
readTimeout = min(readTimeout, 21);

% 합리적인 설정으로 포트를 열기 위한 초기 구성 문자열을 조립합니다.
% 주어진 special settings, baudrate, inputbuffersize를 사용합니다. 또한
% 유효한 데이터 패킷의 끝을 알리는 특수 구분자 문자 코드 'lineTerminator'도
% 설정합니다:
portSettings = sprintf('%s %s BaudRate=%i InputBufferSize=%i Terminator=%i ReceiveTimeout=%f', joker, specialSettings, baudRate, InputBufferSize, lineTerminator, readTimeout );

% portSpec 포트를 portSettings로 열고 핸들을 반환합니다:
myport = IOPort('OpenSerialPort', portSpec, portSettings);

fprintf('Link online: Hit a key on keyboard to start data recording, after that hit any key to finish data collection.\n');
KbStrokeWait;

% ---- 여기에 장치를 설정하고 데이터 스트리밍을 활성화하는 등의 IOPort 설정
% 호출(예: write 및 read 명령)을 넣으면 됩니다...


% ---- 장치별 설정 끝 ----

% 비동기 백그라운드 데이터 수집과 타임스탬프 기록을 시작합니다. 데이터 읽기에는
% 차단 모드(blocking mode)를 사용합니다. 시스템에 더 부담이 적습니다:
asyncSetup = sprintf('%s BlockingBackgroundRead=1 ReadFilterFlags=4 StartBackgroundRead=%i', joker, maxReadQuantum);
IOPort('ConfigureSerialPort', myport, asyncSetup);

% 데이터 수집 시작: 이제부터 드라이버는 직렬 포트에서 데이터를 바이트
% 단위로 읽습니다. maxReadQuantum 바이트가 쌓이거나 패킷 구분자 코드
% 'lineTerminator'가 감지되면 드라이버는 패킷이 완성되었다고 간주합니다.
% 'lineTerminator'가 감지되기 전에 'maxReadQuantum' 바이트보다 적게
% 수신되었다면, 드라이버는 나머지 바이트를 0으로 채웁니다. --> 모든 패킷은
% 0으로 채워지든 아니든 항상 정확히 'maxReadQuantum' 바이트 크기입니다.
%
% 새 패킷의 첫 번째 바이트 수신은 GetSecs() 시간으로 타임스탬프가 기록되고,
% 이후의 IOPort('Read') 호출이 그 타임스탬프들을 반환합니다...

% ---- 여기부터는 MS-Windows에서 작업하는 경우 제한된 일부 IOPOrt 명령만
% 허용됩니다. OS/X와 Linux에서는 제가 알기로 이런 제한이 없습니다.


% 'sampleFreq' Hz에서 1시간 분량 샘플의 타임스탬프 배열을 할당합니다:
tpkt = zeros(1, sampleFreq * 3600);
count = 0;

% 가짜 실험 루프: 아무 키나 누를 때까지 실행합니다:
while ~KbCheck
    % 직렬 포트에서 'maxReadQuantum' 바이트의 새 데이터 패킷을 차단 상태로
    % 기다린 뒤, 패킷 데이터를 uint8로, 그리고 각 패킷 시작의 GetSecs 수신
    % 타임스탬프 'treceived'를 반환합니다:
    [pktdata, treceived] = IOPort('Read', myport, 1, maxReadQuantum);
    
    % 빈 데이터 패킷인가요?
    if ~any(pktdata)
        % 모두 0: 오류로 인한 빈 패킷인가요? 건너뜁니다.
        fprintf('Empty packet received (all zeros) --> SKIPPED\n');
        % while 루프 시작으로 돌아갑니다:
        continue;
    end
    
    % 처리할 데이터가 있습니다. 시연을 위해 pktdata가 실제로 ASCII 텍스트
    % 문자열을 인코딩한다고 가정합니다. 문자열로 변환하고 타임스탬프와 함께
    % 출력합니다. deblank()로 뒤따르는 0 바이트를 제거합니다:
    pktstring = deblank(char(pktdata));
    fprintf('ReceiveTime: %f seconds GetSecs time: Datastring = %s\n', treceived, pktstring);
    
    % 재미 삼아 타임스탬프를 저장합니다:
    count = count + 1;
    tpkt(count) = treceived;
    
    % 여기서 데이터로 유용한 작업을 하세요...
    
    
    % 다음 루프 반복...
end

% 여기서 데이터 수집을 멈추고 싶지만, 수신 버퍼에 아직 대기 중인 데이터가
% 있을 수 있으므로, 지금까지 수신된 모든 데이터를 가져오려고 시도합니다:
tEnd = GetSecs;

fprintf('TRIAL LOOP STOPPED AT t = %f seconds. Now fetching pending data up to that point...\n', tEnd);

% 시스템 시각 tEnd까지 수신된 대기 중인 모든 데이터를 가져옵니다:
while treceived < tEnd
    % 위와 같지만 이번에는 비차단 읽기(flag == 0)입니다. 즉, 데이터 큐의
    % 끝에 도달하면 빈 'pktdata' 변수를 즉시 반환합니다:
    [pktdata, treceived] = IOPort('Read', myport, 0, maxReadQuantum);
    
    % 빈 데이터 패킷인가요?
    if isempty(pktdata) || ~any(pktdata)
        % 모두 0이거나 빈 패킷입니다. 여기서 멈춥니다.
        fprintf('Empty packet received (all zeros) --> END OF DATA FETCH\n');
        % 루프를 빠져나갑니다:
        break;
    end
    
    % 처리할 데이터가 있습니다. 시연을 위해 pktdata가 실제로 ASCII 텍스트
    % 문자열을 인코딩한다고 가정합니다. 문자열로 변환하고 타임스탬프와 함께
    % 출력합니다. deblank()로 뒤따르는 0 바이트를 제거합니다:
    pktstring = deblank(char(pktdata));
    fprintf('ReceiveTime: %f seconds GetSecs time: Datastring = %s\n', treceived, pktstring);
    
    % 재미 삼아 타임스탬프를 저장합니다:
    count = count + 1;
    tpkt(count) = treceived;

    % 다음 반복...
end
    
% tEnd 시각까지의 모든 데이터를 가져왔습니다. 큐에 데이터가 더 남아 있을 수
% 있지만 신경 쓰지 않습니다...


% 데이터 녹음 종료. 백그라운드 읽기 작업을 중지합니다. 이렇게 하면 수신
% 버퍼에 남은 데이터는 버려집니다. 소스 장치가 더 이상 데이터를 전송하지
% 않으면 중지가 약간 까다로울 수 있습니다. 그런 경우 ReceiveTimeout 타임아웃
% 값이 만료될 때까지, 즉 최대 'readTimeout'초 동안 멈춰 있을 수 있습니다.
%
% 따라서 다음 중지 명령을 실행한 뒤에야 송신 장치의 데이터 전송을 멈추는
% 것이 좋습니다.
fprintf('STOPPING DATA COLLECTION: This may take up to %f seconds...\n', readTimeout);
% 이 위치에서 멈춤 현상이 발생하면 이 줄이 도움이 될 수도 있고 아닐 수도 있습니다: IOPort('ConfigureSerialPort', myport, [joker ' BlockingBackgroundRead=0']);
IOPort('ConfigureSerialPort', myport, [joker ' StopBackgroundRead']);

% 이제 드라이버는 데이터를 버렸고 다시 동기 수동 작동 모드입니다. 이제
% 직렬 장치를 종료하는 등의 IOPort 명령을 추가할 수 있습니다...
fprintf('SHUTTING DOWN DEVICE\n');


% 포트와 드라이버를 닫습니다:
fprintf('CLOSING SERIAL PORT\n');
IOPort('Close', myport);
fprintf('DONE.\n');

% 재미 삼아 연속 수신 패킷 사이의 델타를 플로팅합니다:
tpkt = tpkt(1:count);

% msec 단위의 델타:
tpkt = 1000 * diff(tpkt);

% 평균 지연과 샘플 주파수를 출력합니다:
fprintf('Mean delay between packets is %f msecs, i.e., %f Hz real datarate vs. expected %f Hz.\n', mean(tpkt), 1000/mean(tpkt), sampleFreq);

% 플로팅합니다:
close all;
plot(tpkt);

fprintf('Done. Bye!\n');

return;
