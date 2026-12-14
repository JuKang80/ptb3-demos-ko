function ReceivingTriggerFromSerialPortDemo(sampleFreq, baudRate, portSpec, specialSettings)
% 직렬 포트에서 비동기 방식으로 트리거를 수집하고 타임스탬프를 기록하기 위한 템플릿입니다.
%
% ReceivingTriggerFromSerialPortDemo([sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])
%
% 이 데모는 직렬 포트나 USB-Serial 컨버터에 연결된 외부 트리거 장치에서
% 트리거를 효율적으로 기록하는 방법을 보여줍니다. 장치는 최대 'sampleFreq' Hz
% 속도로 트리거 바이트를 보낸다고 가정합니다. 일반적인 장치로는
% fMRI / TMS / MEG / EEG 시스템이나 기타 연구 장비가 있습니다.
%
% 이 데모는 처음 발견한 직렬 포트 또는 선택적으로 'portSpec' 파라미터로
% 지정한 포트(예: 'COM5')에 연결합니다. 'baudRate' Baud의 보드레이트로
% 연결하며, 기본값은 flow-control 없음, 데이터 비트 8, 정지 비트 1,
% 패리티 없음이지만 선택적 'specialSettings' 문자열로 임의의 설정을 지정할
% 수 있습니다(가능한 파라미터는 IOPort OpenSerialPort? 온라인 도움말 참고).
%
% 그런 다음 최대 1시간 동안 중단 없이 기록할 수 있는 수신 버퍼 공간을
% 할당하고 백그라운드 데이터 기록을 시작합니다.
%
% 트리거는 여기 메인 while 루프에서 보여 주듯 실시간으로 읽어 들이거나
% 세션 종료 후 오프라인으로 읽을 수 있습니다.
% 각 트리거에는 수신된 시점의 GetSecs() 타임스탬프가 기록됩니다.
%
% 물론 이 데모의 코드를 이해한 뒤 필요에 맞게 수정해야 합니다.
%
% 정확한 타임스탬핑과 낮은 지연 시간으로 데이터를 수신하려면 직렬 포트를
% 제대로 설정해야 합니다. 해당 주제에 관한 Psychtoolbox 포럼 글
% (예: 게시물 9873)을 검색해 보세요.
%

% History:
% 17.4.12  mk  Written. Derived from DataRecordingFromSerialPortDemo().

% joker 변수: 무시하세요! MK의 내부 테스트용입니다:
joker = '';

%joker = 'Lenient';

% sampleFreq가 제공되었나요?
if ~exist('sampleFreq', 'var')
    sampleFreq = [];
end

if isempty(sampleFreq)
    % 들어오는 트리거 패킷의 예상 샘플링 주파수로 120 Hz 선택:
    sampleFreq = 120;
end

% baudRate가 제공되었나요?
if ~exist('baudRate', 'var')
    baudRate = [];
end

if isempty(baudRate)
    % 낙관적인 기본값 115.2 KBaud 선택:
    baudRate = 115200;
end

% 직렬 포트 사양이 제공되었나요?
if ~exist('portSpec', 'var')
    portSpec = [];
end

if isempty(portSpec)
    % 적합한 직렬 포트를 자동으로 감지하려고 시도:
    portSpec = FindSerialPort([], 1);
end

% 직렬 specialSettings가 제공되었나요?
if ~exist('specialSettings', 'var')
    % 빈 값, 즉 "기본값 사용"으로 설정(8-N-1 인코딩, flow control 없음...)
    specialSettings = [];
end

% 예상 sampleFreq Hz로 각각 최대 1바이트 크기로 들어오는 1시간 분량
% 트리거를 위한 최대 입력 버퍼 크기 계산:
InputBufferSize = sampleFreq * 3600;

% 인터바이트 읽기 타임아웃은 15초 또는 주어진 sampleFreq 샘플링 주파수에서
% 연속 데이터 패킷 사이의 예상 시간의 10배 중 더 큰 값으로 지정합니다.
% 이보다 높거나 낮춰도 되지만 합리적인 시작값입니다. 코드와 장치가
% 스트리밍을 시작할 시간을 주면서도 연결에 문제가 생겼을 때 스크립트가
% 15초 이상 멈추지 않도록 합니다:
readTimeout = max(10 * 1/sampleFreq, 15);

% HACK: 최대 타임아웃을 21초로 제한합니다. Macintosh 컴퓨터에서 필요한데,
% 적어도 OS/X 10.4.11에는 타임아웃 값이 21초보다 높으면 세션 종료 시
% 중지하려 할 때 드라이버가 멈추는 버그가 있는 것으로 보입니다!
readTimeout = min(readTimeout, 21);

% 합리적인 설정(주어진 special settings, baudrate, inputbuffersize)으로
% 포트를 열기 위한 초기 구성 문자열을 조립합니다. 유효한 데이터 패킷의
% 끝을 알리는 특수 구분 문자 코드 'lineTerminator'도 설정합니다:
portSettings = sprintf('%s %s BaudRate=%i InputBufferSize=%i Terminator=0 ReceiveTimeout=%f ReceiveLatency=0.0001', joker, specialSettings, baudRate, InputBufferSize, readTimeout);

% portSpec 포트를 portSettings로 열고 핸들 반환:
myport = IOPort('OpenSerialPort', portSpec, portSettings);

fprintf('Link online: Hit a key on keyboard to start trigger recording, after that hit any key to finish trigger collection.\n');
KbStrokeWait;

% ---- 여기에 장치 설정, 데이터 스트리밍 활성화 등을 위한 write/read 명령 같은
% IOPort 설정 호출을 넣습니다...


% ---- 장치별 설정 끝 ----

% 비동기 백그라운드 트리거 수집과 타임스탬핑을 시작합니다.
% 시스템에 더 부담이 적은 blocking 모드로 데이터를 읽습니다:
asyncSetup = sprintf('%s BlockingBackgroundRead=1 StartBackgroundRead=1', joker);
IOPort('ConfigureSerialPort', myport, asyncSetup);

% 트리거 수신 시작: 이제부터 드라이버가 직렬 포트에서 데이터를 바이트 단위로
% 읽습니다. 트리거 장치에서 1바이트가 수신될 때마다 드라이버는 하나의 트리거
% 펄스가 완료된 것으로 간주합니다. 새 패킷의 첫 바이트 수신 시점이 GetSecs()
% 시간으로 타임스탬프되며, 이후 IOPort('Read') 호출이 그 타임스탬프를
% 반환합니다...

% ---- 여기서부터는 MS-Windows에서 제한된 IOPOrt 명령만 허용됩니다.
% OS/X와 Linux에서는 제가 알기로 이런 제한이 없습니다.


% 'sampleFreq' Hz로 1시간 분량 샘플을 저장할 타임스탬프 배열 할당:
tpkt = zeros(1, sampleFreq * 3600);
count = 0;

% 가짜 실험 루프: 아무 키나 누를 때까지 실행:
while ~KbCheck
    % 직렬 포트에서 1바이트 트리거로 이루어진 새 데이터 패킷을 blocking 방식으로
    % 기다린 뒤, 패킷 데이터를 uint8로, 그리고 각 패킷 시작 시점의 GetSecs 수신
    % 타임스탬프 'treceived'를 반환:
    [pktdata, treceived] = IOPort('Read', myport, 1, 1);

    % 이제 'pktdata'는 대부분 비어 있거나 임의의 숫자일 것입니다. 직렬 포트로
    % 수신되는 일반적인 트리거는 내용이 의미 없고, 도착했다는 사실과 도착한
    % 시점만 정보로 담기 때문입니다:
    fprintf('ReceiveTime: %f seconds GetSecs time.\n', treceived);
    
    % 그냥 타임스탬프 저장:
    count = count + 1;
    tpkt(count) = treceived;
    
    % 다음 루프 반복...
end

% 이제 트리거 수집을 중지하고 싶지만 수신 버퍼에 아직 대기 중인 데이터가
% 있을 수 있으므로, 이 시점까지 수신된 모든 데이터를 가져옵니다:
tEnd = GetSecs;

fprintf('TRIAL LOOP STOPPED AT t = %f seconds. Now fetching pending triggers up to that point...\n', tEnd);

% 시스템 시간 tEnd까지 수신된 대기 중인 모든 데이터 가져오기:
while (treceived < tEnd) && (IOPort('BytesAvailable', myport) > 0)
    % 위와 같지만 이번에는 non-blocking 읽기(flag == 0):
    [pktdata, treceived] = IOPort('Read', myport, 0, 1);
    
    fprintf('ReceiveTime: %f seconds GetSecs time.\n', treceived);
    
    % 그냥 타임스탬프 저장:
    count = count + 1;
    tpkt(count) = treceived;

    % 다음 반복...
end
    
% tEnd 시점까지의 데이터를 모두 가져왔습니다. 큐에 데이터가 더 남아 있을 수
% 있지만, 실험 세션이 "공식적으로" 끝난 뒤에 도착한 고아 트리거에는 신경 쓰지
% 않습니다...


% 데이터 기록 끝. 백그라운드 읽기 작업을 중지합니다. 수신 버퍼에 남은
% 데이터는 버려집니다. 원본 장치가 더 이상 송신하지 않으면 중지가 다소
% 까다로울 수 있습니다. 이 경우 ReceiveTimeout 타임아웃 값이 만료될 때까지,
% 즉 최대 'readTimeout'초 동안 멈춰 있을 수 있습니다.
%
% 따라서 아래 중지 명령을 실행한 뒤에 송신 장치의 데이터 전송을 중지하는 것이
% 좋습니다.
fprintf('STOPPING DATA COLLECTION: This may take up to %f seconds...\n', readTimeout);

% 이 위치에서 멈추는 현상이 발생하면 이 줄이 도움이 될 수도 있고 아닐 수도 있습니다: IOPort('ConfigureSerialPort', myport, [joker ' BlockingBackgroundRead=0']);
IOPort('ConfigureSerialPort', myport, [joker ' StopBackgroundRead']);

% 이제 드라이버는 데이터를 버리고 다시 동기 수동 모드로 동작합니다.
% 이제 직렬 장치를 종료하기 위한 어떤 IOPort 명령이든 추가할 수 있습니다...
fprintf('SHUTTING DOWN DEVICE\n');


% 포트와 드라이버 닫기:
fprintf('CLOSING SERIAL PORT\n');
IOPort('Close', myport);
fprintf('DONE.\n');

% 재미 삼아 연속 수신 패킷 사이의 델타 플롯:
tpkt = tpkt(1:count);

% 델타(msec):
tpkt = 1000 * diff(tpkt);

% 평균 지연과 샘플 주파수 출력:
fprintf('Mean delay between triggers is %f msecs, i.e., %f Hz real datarate vs. expected %f Hz.\n', mean(tpkt), 1000/mean(tpkt), sampleFreq);

% 플롯:
close all;
plot(tpkt);

fprintf('Done. Bye!\n');

return;
