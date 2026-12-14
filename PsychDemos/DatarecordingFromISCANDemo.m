function DatarecordingFromISCANDemo(portSpec, sampleFreq, maxComponents, baudRate, specialSettings)
% 직렬 포트에서 비동기적으로 데이터를 수집하고 타임스탬프를 기록하는 템플릿입니다.
%
% DatarecordingFromSerialPortDemo([portSpec=auto-detect][, sampleFreq=240][maxComponents=2][, baudRate=115200][, specialSettings=None])
%
% 이 데모는 직렬 포트나 USB-직렬 변환기를 통해 연결된 ISCAN 아이트래커의
% 데이터를 효율적으로 기록하는 방법을 보여 줍니다. 장치는 ASCII 스트리밍
% 모드에서 최대 'maxComponents'개의 시선 샘플 컴포넌트로 이루어진 패킷으로
% 데이터를 스트리밍한다고 가정합니다.
%
% 이 데모는 처음 발견된 직렬 포트에 연결하거나, 선택적으로 'portSpec'
% 매개변수(예: 'COM5')로 지정된 포트에 연결합니다. 'baudRate' Baud의 전송
% 속도로 연결하며, 기본적으로 흐름 제어 없음, 데이터 비트 8개, 정지 비트 1개,
% 패리티 없음이지만, 선택적 'specialSettings' 문자열로 임의의 설정을 할 수
% 있습니다(가능한 매개변수는 IOPort OpenSerialPort 온라인 도움말 참고).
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
% 이상한 장치를 연결할지는 우리도 모르지만, 기본 매개변수 설정은 아이트래커
% 같은 일부 단순한 장치에서 동작할 수 있습니다.
%
% 정확한 타임스탬프와 낮은 지연으로 데이터를 수신하려면 직렬 포트를
% 올바르게 설정해야 합니다. 이 주제에 관한 Psychtoolbox 포럼 게시물을
% 검색해 보세요(예: 메시지 9873).
%
% 다음 설정은 ISCAN DQW 소프트웨어에서 수행해야 합니다(ISCAN 소프트웨어
% 문서 인용):
%
% DQW에서 직렬 출력 기능을 활성화하려면: DQW "System Configuration" 대화
% 상자에서 "Serial I/O" 탭을 선택합니다. 사용 가능한 COM 채널 중 사용할 COM
% 포트를 "Data I/O"로 지정하고, 전송 속도를 수신 시스템에 맞추고, 활성 상태로
% "Output"을 선택합니다. "OK"를 클릭해 시스템 구성 변경을 등록합니다. "Options"
% 버튼을 클릭해 DQW 화면 왼쪽 아래에 "Auxiliary Output Controls" 패널이 나타날
% 때까지 누릅니다. 그런 다음 "Serial" 탭이 아직 앞에 보이지 않으면 클릭합니다.
% 선호도에 따라 출력 유형으로 "Raw Binary" 또는 "Raw ASCII"를 선택합니다.
% 각각 6개 매개변수로 이루어진 두 개의 매개변수 뱅크, 총 최대 12개의 매개변수를
% 각 데이터 샘플과 함께 출력할 수 있습니다. 시작하려면 "Param Bank" 1을 선택하고
% 원하는 매개변수로 채널(01 -> 06)을 채웁니다. 각 채널 오른쪽의 "..." 버튼을
% 클릭하면 열리는 팝업 목록에서 원하는 매개변수를 선택하면 됩니다. 채널을
% 순서대로 채우고, 사용하지 않는 채널에는 매개변수 "................"이
% 선택되어 있는지 확인해 데이터 전송 시간을 최소화하세요. 6개보다 많은
% 매개변수가 필요하면 "Param Bank" 2를 선택하고 위와 같은 방법으로
% 채널 07 -> 12를 채웁니다. 위 단계를 마치면 "Track Active"가 활성화될 때마다
% 각 시스템 데이터 샘플에 대해 지정한 COM 포트로 데이터 패킷이 출력됩니다.
% 데이터 패킷은 채널 순서(01 -> 12)대로 지정된 매개변수 중 비어 있지 않은
% 채널 데이터 값들로 구성됩니다.
%
% DQW에서 직렬 입력 기능을 활성화하려면: DQW "System Configuration" 대화
% 상자에서 "Serial I/O" 탭을 선택합니다. 사용 가능한 COM 채널 중 사용할 COM
% 포트를 "Data I/O"로 지정하고, 전송 속도를 원격 데이터 전송 시스템에 맞추고,
% 활성 상태로 "Input"을 선택합니다. "OK"를 클릭해 시스템 구성 변경을
% 등록합니다. 위 단계를 마치면 DQW 시스템이 원격 소스에서 직렬 명령을 받을
% 준비가 됩니다. 모든 DQW 원격 직렬 명령은 128에서 255 사이(80 -> FF Hex)의
% 단일 바이트입니다. "Track Active"가 활성화될 때마다 DQW 시스템은 0에서
% 127 사이(00 and 7F Hex)의 단일 직렬 바이트를 동기화 데이터 마커로 수신하고
% 기록할 수 있습니다. 이 바이트들은 DQW 프로그램에서 표시나 기록용 매개변수
% 선택을 할 때마다 매개변수 "SerIn0"으로 표현됩니다. 직렬 포트를 통해 데이터
% 기록을 트리거하려면 DQW "System Configuration" 대화 상자에서 "Recording" 탭을
% 선택하고 녹음 "Trigger"를 "Serial"로 설정합니다.
%
% 이 내용을 알아낸 Sebastian Moeller에게 감사합니다.
%

% History:
% 16.9.09  mk  Written, derived from DataRecordingFromSerialPortDemo.

% joker 변수: 무시하세요! MK의 내부 테스트 전용입니다:
joker = '';

% MK: MK 사이트에서의 테스트 전용: joker = 'Lenient';

% maxReadQuantum가 제공되었나요?
if ~exist('maxComponents', 'var')
    maxComponents = [];
end

if isempty(maxComponents)
    % 단일 데이터 패킷은 종료 바이트를 포함해 16바이트를 넘지 않는다고
    % 가정합니다:
    maxComponents = 2;
end

% 각 컴포넌트는 7바이트(공백 + xxx.x 숫자 + 탭 구분자)이고, 끝에는
% lineTerminator가 마지막 항목이 되는 CR+LF 조합이 있습니다:
maxReadQuantum = maxComponents * 7 + 2;

% ISCAN의 줄 종결자는 ASCII 코드 10, 즉 LF, NL, 개행/줄바꿈입니다:
lineTerminator = 10;

% sampleFreq가 제공되었나요?
if ~exist('sampleFreq', 'var')
    sampleFreq = [];
end

if isempty(sampleFreq)
    % 들어오는 데이터 패킷의 예상 샘플링 주파수로 ISCAN용 240 Hz를
    % 선택합니다:
    sampleFreq = 240;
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
    % 적합한 직렬 포트를 자동으로 감지해 보십시오:
    portSpec = FindSerialPort([], 1);
end

% 직렬 specialSettings가 제공되었나요?
if ~exist('specialSettings', 'var')
    % 빈 값, 즉 "기본값 사용"으로 설정합니다. 기본값은 8-N-1 인코딩,
    % 흐름 제어 없음입니다...
    specialSettings = [];
end

% 예상 sampleFreq Hz로 들어오고 각 크기가 최대 maxReadQuantum 바이트인
% 데이터 패킷 1시간 분량을 위한 최대 입력 버퍼 크기를 계산합니다:
InputBufferSize = maxReadQuantum * sampleFreq * 3600;

% 바이트 간 읽기 타임아웃을 15초 또는 주어진 sampleFreq 샘플링 주파수에서
% 연속 데이터 패킷 사이의 예상 시간의 10배 중 더 큰 값으로 지정합니다.
% 이보다 높거나 낮게 할 수도 있지만, 이 정도가 합리적인 출발점으로 보입니다:
% 코드와 장치에 스트리밍을 시작할 시간을 주면서도, 연결에 문제가 생겼을 때
% 스크립트가 15초 넘게 멈춰 있지 않게 해 줍니다:
readTimeout = max(10 * 1/sampleFreq, 15);

% HACK: 최대 타임아웃을 21초로 제한합니다. 적어도 OS/X 10.4.11에는 세션
% 끝에서 중지하려 할 때 타임아웃 값이 21초보다 크면 드라이버가 멈춰 버리는
% 버그가 있는 것으로 보여 Macintosh 컴퓨터에서 필요합니다!
readTimeout = min(readTimeout, 21);

% 합리적인 설정으로 포트를 열기 위한 초기 구성 문자열을 조립합니다:
% specialSettings, baudrate, inputbuffersize가 주어집니다. 또한 유효한
% 데이터 패킷의 끝을 알리는 특수 구분 문자 코드 'lineTerminator'도
% 설정합니다:
portSettings = sprintf('%s %s BaudRate=%i InputBufferSize=%i Terminator=%i ReceiveTimeout=%f ReceiveLatency=0.001', joker, specialSettings, baudRate, InputBufferSize, lineTerminator, readTimeout );

% portSettings로 portSpec 포트를 열고 핸들을 반환합니다:
myport = IOPort('OpenSerialPort', portSpec, portSettings);

fprintf('Link online: Hit a key on keyboard to start data recording, after that hit any key to finish data collection.\n');
KbStrokeWait;

% ---- 여기에 장치 설정, 데이터 스트리밍 활성화 등을 위한 IOPort 설정 호출
% (예: 쓰기 및 읽기 명령)을 넣으면 됩니다...

iscan_start_code = char(hex2dec('84'));
iscan_stop_code = char(hex2dec('88'));

% 아직 중지되지 않았으면 트래커를 중지합니다:
IOPort('Write', myport, iscan_stop_code);

% 조금 기다립니다...
WaitSecs(1);

% 데이터 버퍼를 비우고 남은 찌꺼기를 읽어 버립니다:
IOPort('Purge', myport);

WaitSecs(0.5);

IOPort('Read', myport);

% 정말 비었나요? 그러길 바랍니다.
if IOPort('BytesAvailable', myport) > 0
    warning('Trouble ahead!! Check your eyetracker!'); %#ok<WNTAG>
end

% 모든 버퍼가 비었고 장치가 유휴 상태이므로 시작할 준비가 되었습니다:

% 백그라운드 읽기를 구성합니다.
asyncSetup = sprintf('%s BlockingBackgroundRead=1 ReadFilterFlags=4', joker);
IOPort('ConfigureSerialPort', myport, asyncSetup);

% 트래커를 시작합니다:
IOPort('Write', myport, iscan_start_code);

% ---- 장치별 설정 끝 ----

% 비동기 백그라운드 데이터 수집과 타임스탬프 기록을 시작합니다. 데이터를
% 읽을 때는 블로킹 모드를 사용합니다 - 시스템에 더 부담이 적습니다:
asyncSetup = sprintf('%s StartBackgroundRead=%i', joker, maxReadQuantum);
IOPort('ConfigureSerialPort', myport, asyncSetup);

% 데이터 수집이 시작되었습니다: 이제부터 드라이버는 직렬 포트에서 데이터를
% 바이트 단위로 읽습니다. maxReadQuantum 바이트가 모이거나 패킷 구분 코드
% 'lineTerminator'가 감지되면 드라이버는 패킷이 완성되었다고 판단합니다.
% 'lineTerminator'가 감지되기 전에 'maxReadQuantum'보다 적은 바이트만
% 수신되었다면, 드라이버는 나머지 바이트를 0으로 채웁니다. --> 모든 패킷은
% 0으로 채워지든 아니든 항상 정확히 'maxReadQuantum' 바이트 크기입니다.
%
% 새 패킷의 첫 번째 바이트가 수신된 시각은 GetSecs() 시간으로 타임스탬프가
% 기록되고, 이후 IOPort('Read') 호출이 그 타임스탬프들을 반환합니다...

% ---- 여기부터는 MS-Windows에서 작업하는 경우 허용되는 IOPOrt 명령이
% 제한됩니다. OS/X와 Linux에는 제가 알기로 이런 제한이 없습니다.


% 'sampleFreq' Hz로 1시간 분량의 샘플을 위한 타임스탬프 배열을 할당합니다:
tpkt = zeros(1, sampleFreq * 3600);
count = 0;

% 가짜 실험 루프: 아무 키나 누를 때까지 실행합니다:
while ~KbCheck
    % 직렬 포트에서 'maxReadQuantum' 바이트 크기의 새 데이터 패킷을
    % 블로킹으로 기다린 다음, 패킷 데이터를 uint8들로, 그리고 각 패킷 시작의
    % GetSecs 수신 타임스탬프 'treceived'를 반환합니다:
    [pktdata, treceived] = IOPort('Read', myport, 1, maxReadQuantum);
    
    % 빈 데이터 패킷인가요?
    if ~any(pktdata)
        % 전부 0: 오류로 인한 빈 패킷인가요? 건너뜁니다.
        fprintf('Empty packet received (all zeros) --> SKIPPED\n');
        % while 루프 시작으로 돌아갑니다:
        continue;
    end
    
    % 처리할 데이터가 있습니다. 시연을 위해 pktdata가 실제로 ASCII 텍스트
    % 문자열을 인코딩한다고 가정합니다. 문자열로 변환해 출력하고 그 타임스탬프도
    % 출력합니다. 뒤쪽 0 바이트를 제거하기 위해 deblank()를 사용합니다:
    pktstring = deblank(char(pktdata));
    fprintf('ReceiveTime: %f seconds GetSecs time: Datastring = %s\n', treceived, pktstring);
    
    % 재미 삼아 타임스탬프를 저장합니다:
    count = count + 1;
    tpkt(count) = treceived;
    
    % 여기에서 데이터로 유용한 작업을 하면 됩니다...
    
    
    % 다음 루프 반복...
end

% 여기서 데이터 수집을 중지하고 싶습니다. 하지만 수신 버퍼에 아직 대기 중인
% 데이터가 남아 있을 수 있으므로, 이 시점까지 수신된 모든 데이터를 가져오도록
% 시도합니다:
tEnd = GetSecs;

fprintf('TRIAL LOOP STOPPED AT t = %f seconds. Now fetching pending data up to that point...\n', tEnd);

% 시스템 시간 tEnd까지 수신된 모든 대기 데이터를 가져옵니다:
while treceived < tEnd
    % 위와 같지만 이제는 비블로킹 읽기(flag == 0)입니다. 즉, 데이터 큐의
    % 끝에 도달하면 빈 'pktdata' 변수를 즉시 반환합니다:
    [pktdata, treceived] = IOPort('Read', myport, 0, maxReadQuantum);
    
    % 빈 데이터 패킷인가요?
    if isempty(pktdata) || ~any(pktdata)
        % 전부 0이거나 빈 패킷입니다. 여기서 멈춥니다.
        fprintf('Empty packet received (all zeros) --> END OF DATA FETCH\n');
        % 루프를 빠져나갑니다:
        break;
    end
    
    % 처리할 데이터가 있습니다. 시연을 위해 pktdata가 실제로 ASCII 텍스트
    % 문자열을 인코딩한다고 가정합니다. 문자열로 변환해 출력하고 그 타임스탬프도
    % 출력합니다. 뒤쪽 0 바이트를 제거하기 위해 deblank()를 사용합니다:
    pktstring = deblank(char(pktdata));
    fprintf('ReceiveTime: %f seconds GetSecs time: Datastring = %s\n', treceived, pktstring);
    
    % 재미 삼아 타임스탬프를 저장합니다:
    count = count + 1;
    tpkt(count) = treceived;

    % 다음 반복...
end
    
% tEnd 시점까지의 데이터를 모두 가져왔습니다. 큐에 더 남은 데이터가 있을 수
% 있지만 신경 쓰지 않습니다...


% 데이터 기록 끝. 백그라운드 읽기 작업을 중지합니다. 그러면 수신 버퍼에 남은
% 데이터는 버려집니다. 소스 장치가 더 이상 전송하지 않으면 중지가 조금
% 까다로울 수 있습니다. 그럴 때는 ReceiveTimeout 타임아웃 값이 만료될 때까지
% 즉, 최대 'readTimeout' 초까지 멈춰 있을 수 있습니다.
%
% 따라서 데이터 전송 장치의 데이터 전송은 다음 중지 명령을 실행한 뒤에
% 중지하는 것이 좋습니다.
fprintf('STOPPING DATA COLLECTION: This may take up to %f seconds...\n', readTimeout);
% 이 지점에서 멈춤이 발생하면 이 줄이 도움이 될 수도 있고 아닐 수도 있습니다: IOPort('ConfigureSerialPort', myport, [joker ' BlockingBackgroundRead=0']);
IOPort('ConfigureSerialPort', myport, [joker ' StopBackgroundRead']);

% 이제 드라이버는 데이터를 버렸고 다시 동기 수동 작동 모드에 있습니다.
% 지금 직렬 장치를 종료하기 위해 어떤 IOPort 명령이든 추가할 수 있습니다...
fprintf('SHUTTING DOWN DEVICE\n');

% 트래커를 중지합니다:
IOPort('Write', myport, iscan_stop_code);

% 조금 기다립니다...
WaitSecs(1);

% 포트와 드라이버를 닫습니다:
fprintf('CLOSING SERIAL PORT\n');
IOPort('Close', myport);
fprintf('DONE.\n');

% 재미 삼아 연속으로 수신된 패킷 사이의 간격을 그려 봅니다:
tpkt = tpkt(1:count);

% 밀리초 단위 간격:
tpkt = 1000 * diff(tpkt);

% 평균 지연과 샘플링 주파수를 출력합니다:
fprintf('Mean delay between packets is %f msecs, i.e., %f Hz real datarate vs. expected %f Hz.\n', mean(tpkt), 1000/mean(tpkt), sampleFreq);

% 그래프로 표시합니다:
close all;
plot(tpkt);

fprintf('Done. Bye!\n');

return;
