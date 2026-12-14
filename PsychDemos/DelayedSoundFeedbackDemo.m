function DelayedSoundFeedbackDemo(reqlatency, duplex, freq, minLatency, device, channels)
% 사용법: DelayedSoundFeedbackDemo([reqlatency=150 ms][, duplex=0][, freq]=48000[, minLatency=10 ms][, device][, channels=2])
%
% 주의: 정확한 피드백 타이밍에 의존한다면 반드시 측정 장비로 이 스크립트의
% 타이밍을 검증하세요!!!
%
% 지연을 제어할 수 있는 오디오 피드백을 위해 새 Psychtoolbox 사운드 드라이버인
% PsychPortAudio()의 사용법을 보여주는 데모입니다.
%
% 기본 녹음 장치에서 소리를 캡처한 다음, 선택한 지연 시간 뒤에 기본 출력 장치를
% 통해 재생합니다.
%
% 매개변수와 의미:
%
% 'reqlatency' 소리 입력과 출력 사이에 원하는 피드백 지연 시간(밀리초). 0으로
% 설정하면 주어진 환경에서 가능한 가장 낮은 지연 시간을 요청합니다. 기본값은
% 150 msec입니다. 달성 가능한 최소 지연 시간은 운영체제, 사운드 카드 드라이버,
% 컴퓨터 하드웨어, 사운드 하드웨어의 성능에 따라 제한됩니다. 아주 고품질
% 시스템만이 5 msec 미만의 지연 시간을 낼 수 있고, 좋은 시스템은 20 msec
% 미만이 가능하지만, 성능이 낮은 환경에서는 20 msec보다 훨씬 큰 지연 시간만
% 허용될 수 있습니다. 타이밍 글리치나 들리는 아티팩트 없이 안정적으로 낮은 지연
% 시간을 얻으려면 이 데모의 매개변수와 시스템 설정을 모두 신중하게 조정해야 할
% 수 있습니다. 최적의 매개변수 조합은 환경마다 다릅니다.
%
% 'duplex' = full-duplex 모드와 half-duplex 모드 중 선택:
%
% 사운드 하드웨어에 따라 'duplex'를 기본값 0(2회의 half-duplex 모드, 즉 simplex
% 모드)으로 둘 수도 있고, 1(full-duplex 모드)로 설정할 수도 있습니다. 주어진
% 시스템에서는 이 중 하나만 안정적으로(또는 아예) 동작합니다.
% OSX에서는 사운드 하드웨어에 따라 다릅니다. IntelMac은 half-duplex 모드로 잘
% 동작하며, 일부 PowerMac은 full-duplex 모드가 필요할 수 있습니다. 다만
% 'reqlatency' == 0인 최소 지연 모드를 제외하면, 적어도 Intel 기반 Macintosh
% 컴퓨터의 내장 사운드칩에서는 simplex 모드가 훨씬 더 높은 정확도와 안정성을
% 제공합니다. Linux에서는 사용 중인 카드에 따라 성능이 달라집니다.
%
% 'freq' = 샘플링 주파수(Hz). 기본값은 자동 감지입니다. 달성 가능한 최댓값은
% 사용하는 사운드카드에 따라 다릅니다. Intel Mac 내장 사운드칩은 최대 96000 Hz를
% 지원하며, 고급 사운드카드는 상황에 따라 192000 Hz까지 허용할 수 있습니다.
% 주파수를 높이면 최소 지연 시간은 줄어들지만 시스템 부하와 글리치 발생 확률이
% 높아집니다.
%
% 'minLatency'는 드라이버용 조정 매개변수이자 피드백의 최소 달성 가능 지연
% 시간에 대한 하드 제약입니다. OSX에서는 무시되지만, Linux와 MS-Windows에서는
% 지연 시간과 안정성 사이의 균형을 조정하는 데 사용할 수 있습니다. 고급 카드는
% 기본값인 10 msec보다 훨씬 낮은 값도 허용할 수 있고, 저가형 카드는 낮은
% 설정에서 오작동할 수 있습니다.
%
% 'device' 사용할 사운드카드의 선택적 장치 인덱스.
%
% 'channels' 사용할 입력 및 출력 채널 수. 기본값은 2입니다.
%
% 다양한 환경별 참고 팁:
%
% Intel Mac의 내장 사운드칩과 OSX 환경에서는 제어된 낮은 지연 시간의 피드백을
% 위해 duplex = 0을 선택하고 주파수는 96000 Hz로 설정하세요. 최소 지연 모드가
% 필요하다면 reqlatency = 0, duplex = 1을 시도해 볼 수 있습니다.
%
% MS-Windows에서는 최소 지연 피드백을 위해 reqlatency = 0을, 제어된 지연의
% 피드백을 위해서는 양의 값을 사용하세요. 'minLatency' 매개변수를 조절해 드라이버
% 오류 메시지나 크래킹 노이즈, 정적 잡음 같은 들리는 아티팩트가 생기지 않는
% 가장 낮은 값까지 가능한 한 낮게 설정하세요. 'freq'는 가능한 한 높게 설정해
% 보세요. 캡처 + 재생에 사용할 수 있는 최댓값은 사운드카드 설명서를 확인하세요.
% 예를 들어 Soundblaster Audigy ZS 2는 이 모드에서 최대 48000 Hz로 제한되는 것
% 같습니다.
%
% Linux에서는 카드에 따라 제대로 조정하면 2 msec 미만의 극히 낮은 지연 시간을
% 허용하는 경우가 있다는 것 외에는 일반적인 말을 할 수 없습니다. 인터넷에서
% 팁을 찾아보세요.
%
% 짧은 지연 시간이 필요하다면 "help InitializePsychSound"를 꼼꼼히 읽거나 포럼에
% 문의하세요.
%

% History:
% 07/20/2007 Written (MK)
% 07/19/2009 Derived and largely rewritten from BasicSoundFeedbackDemo (MK)
% 08/02/2009 Add support for 'DirectInputMonitoring' for reqLatency=0 (MK)
% 04/03/2011 Disable dynamic adaptation of captureQuantum. It causes
%            artifacts at some feedback delay settings. (MK)
% 11/07/2018 Cosmetic, allow 'device' selection, help text updates.

% 디버그 출력 수준:
verbose = 1;

% 이전 실행에서 남은 플롯이 있으면 닫습니다:
close all;

% 진단용 타임스탬프를 큰 배열에 저장합니다:
tc = 0;
tstats = zeros(4, 1000000);

% PTB-3에서 실행 중인지 확인합니다. 아니면 중단합니다.
PsychDefaultSetup(1);

% 나중에 시간이 중요한 부분에서 쓸 GetSecs를 미리 불러옵니다:
GetSecs;

fprintf('\n\nTHIS MAY OR MAY NOT WORK RELIABLY ON YOUR SETUP!\nTEST IT WITH MEASUREMENT EQUIPMENT IF YOU DEPEND ON ACCURATE FEEDBACK\nTIMING!!!\n\n');

% KbCheck에서는 ESCape 키만 확인해 불필요한 처리와 계산 시간을 줄입니다:
RestrictKeysForKbCheck(KbName('ESCAPE'));

% 지연 시간이 주어졌나요? 아니면 기본값 150 msec를 사용합니다.
if nargin < 1 || isempty(reqlatency)
    reqlatency = 150;
end

if nargin < 2 || isempty(duplex)
    duplex = 0;
end

if nargin < 3 || isempty(freq)
    freq = 48000; % 다중 온보드 사운드칩의 duplex 동작에서 안전한 최댓값으로 보입니다.
end

if nargin < 4
    minLatency = [];
end

if isempty(minLatency)
    % 다른 값이 주어지지 않으면 안전 마진으로 10 msec를 기본값으로 사용합니다:
    % 어떤 설정을 하더라도 minLatency보다 낮은 지연 시간은 달성할 수 없습니다:
    minLatency = 10;
end

% 요청된 minLatency를 msec에서 초로 변환합니다:
minLatency = minLatency / 1000;

if ~IsWin
    % Windows가 아닌 시스템에서는 minLatency를 []로 설정해 자동 선택하게 합니다:
    % PsychPortAudio 드라이버가 다른 OS에서 가장 잘 선택하지만, Windows에는
    % 좋은 규칙이 없으므로 사용자가 저지연에 충분히 낮으면서도 안정적이고
    % 글리치 없는 오디오에 충분히 높은 값을 찾을 때까지 시행착오를 거쳐야 합니다:
    minLatency = [];
end

if nargin < 5
    device = [];
end

% 요청된 지연 시간을 msec에서 초로 변환합니다:
lat = reqlatency / 1000;

% 키보드의 모든 키가 놓일 때까지 기다립니다:
KbReleaseWait;

% 사운드 드라이버를 저수준으로 초기화합니다:
InitializePsychSound(1);

% 가장 공격적인 지연 모드인 latmode = 4를 선택합니다. 다른 실행 중인 사운드
% 애플리케이션을 방해하거나 충돌시키고 많은 리소스를 소모하더라도 낮은 지연과
% 정확한 타이밍을 얻으려고 시도합니다. 가장 높은 성능 설정을 달성하지 못하면
% 오류로 실패합니다:
latmode = 4;

if nargin < 6 || isempty(channels)
    channels = 2;
end

if (reqlatency == 0) && duplex
    % 특수 사례: 최소 지연의 full-duplex 모드입니다. PsychPortAudio의 full-duplex
    % 모니터링 모드를 활성화해 Matlab을 우회합니다. 드라이버가 캡처한 모든 소리를
    % 가능한 가장 낮은 지연으로 출력에 직접 피드백합니다. 하지만 지연 시간이나
    % 소리를 제어할 수 없고, 이 기능은 full-duplex 하드웨어에서만 동작합니다...
    pa = PsychPortAudio('Open', device, 4+2+1, latmode, freq, channels, [], minLatency);

    % 이제 장치가 열렸으니 일부 사운드카드에서 지원하는 "Zero latency direct input
    % monitoring" 기능을 활성화해 봅니다.
    %
    % 참고: Psychtoolbox 3.0.15 기준으로 direct input monitoring은 현재 *어떤*
    % 운영체제에서도 지원되지 않습니다!
    %
    % 지원되는 경우 이 기능은 사운드카드 자체에서 확장 처리 없이, 그리고 호스트
    % 컴퓨터나 드라이버의 처리 없이 입력 커넥터의 소리를 출력 커넥터로 직접
    % 라우팅합니다. 고급 카드의 일반적인 구현은 카드의 아날로그 믹싱 회로와
    % 증폭 회로를 설정해 AD/DA 변환조차 없이 아날로그 신호를 입력에서 출력으로
    % 직접 라우팅합니다. 이렇게 하면 진정한 제로 지연 피드백을 제공할 수
    % 있습니다.
    %
    % 이 호출은 모든 입력(inputChannel = -1)을 출력 0 및 그 이후(outputChannel = 0)
    % 으로 라우팅 활성화(=1)를 요청하며, 이득은 0 데시벨(gain = 0.0) 즉 신호의
    % 감쇠나 증폭 없이 적용합니다. 스테레오 출력에서는 stereoPan = 0.5 설정에 따라
    % 왼쪽 50%, 오른쪽 50%로 신호가 균등하게 분배됩니다.
    % 자세한 내용과 추가 매개변수에 대해서는 "PsychPortAudio DirectInputMonitoring?"
    % 을 참고하세요. 아래 주석 처리된 호출...
    % diResult = PsychPortAudio('DirectInputMonitoring', pa, 1);    
    % ...도 같은 동작을 하며, 확장된 호출은 사용 가능한 선택적 매개변수와 기본
    % 설정을 보여주기 위한 것입니다.
    %
    % 반환값 'diResult'는 호출이 성공하면 0입니다. diResult가 0이 아니면 하드웨어가
    % 지원하지 않거나 드라이버가 지원하지 않아 direct input monitoring을 활성화하고
    % 구성하지 못했음을 뜻합니다. 여러 0이 아닌 반환 코드의 의미는 도움말을 참고하세요.
    diResult = PsychPortAudio('DirectInputMonitoring', pa, 1, -1, 0, 0.0, 0.5);

    % direct input monitoring이 동작하나요(diResult == 0)? 그러면 준비 끝입니다.
    % 그렇지 않으면 동작하지 않으므로 PsychPortAudio의 full-duplex 모니터링 모드를
    % 대신 사용해야 합니다. 이는 두 번째로 좋은 대안이지만 분명 제로 지연은
    % 아닙니다:
    if diResult > 0
        % 실패했습니다! 폴백 구현을 사용해야 합니다:    
        fprintf('Full-duplex monitoring mode active.\n');
        PsychPortAudio('Start', pa, 0, 0, 1);
        while ~KbCheck
            WaitSecs(0.5);
            s=PsychPortAudio('GetStatus', pa);
            disp(s);
            if s.CaptureStartTime > 0
                fprintf('Estimated minimal roundtrip latency is %f msecs.\n', 1000 * (s.StartTime - s.CaptureStartTime));
            end
        end
        PsychPortAudio('Stop', pa);
    else
        % direct input monitoring이 활성화되었습니다 :-) 여기서는 사용자가 키를
        % 눌러 데모를 끝낼 때까지 기다리는 것 외에 할 일이 없습니다:
        fprintf('Zero latency direct input monitoring mode active.\n');
        KbPressWait;

        % 사용자가 마치기를 원합니다. 입력 모니터링을 비활성화합니다:
        PsychPortAudio('DirectInputMonitoring', pa, 0);
    end

    % 완료 - 장치와 드라이버를 닫습니다:
    PsychPortAudio('Close');

    return;
end

if ~duplex
    % 기본 오디오 장치 []를 모드 2(== 오디오 캡처 전용), 필요한 지연 클래스
    % latmode == 저지연 모드, 주파수 freq Hz, 스테레오 캡처용 'channels' 사운드
    % 채널로 엽니다. 오디오 장치의 핸들을 반환합니다:
    painput = PsychPortAudio('Open', device, 2, latmode, freq, channels, [], minLatency);
else
    % 같은 절차지만 full-duplex 동작용으로 엽니다:
    painput = PsychPortAudio('Open', device, 2+1, latmode, freq, channels, [], minLatency);
    % 출력 장치와 입력 장치가 같습니다...
    paoutput = painput;
end

% 내부 오디오 녹음 버퍼를 최소 10초 용량으로 미리 할당합니다. 요청된 지연
% 시간이 더 크면 그보다 더 크게 잡을 수 있습니다:
PsychPortAudio('GetAudioData', painput, max(2 * lat, 10));

if ~duplex
    % 기본 오디오 장치 []를 재생(모드 1), 저지연(2), freq Hz 출력으로 엽니다:
    paoutput = PsychPortAudio('Open', device, 1, latmode, freq, channels, [], minLatency);
end

% 실제로 선택된 샘플링 주파수를 가져옵니다:
s = PsychPortAudio('GetStatus', painput);
freq = s.SampleRate;

% 충분히 큰 제로 초기화(= 무음) 출력 오디오 버퍼를 할당합니다. 요청된 지연
% 시간의 3배이되 최소 30초입니다. 더 영리하게 할 수도 있지만, 이 방법은
% 안전하고 간단하며 메모리는 저렴합니다:
outbuffersize = floor(freq * 3 * max(lat, 10));
PsychPortAudio('FillBuffer', paoutput, zeros(channels, outbuffersize));

% 오디오 재생을 즉시 시작하고 시작될 때까지 기다립니다. 시작 타임스탬프,
% 즉 출력 버퍼의 첫 샘플이 스피커에 도달할 시스템 시간을 변수 'playbackstart'에
% 받습니다.
%
% full-duplex 모드에서는 paoutput 장치를 시작하면 위에서 본 것처럼 painput
% 장치도 함께 시작되지만, 반환되는 타임스탬프는 항상 오디오 출력 시작 시점의
% 것입니다:
playbackstart = PsychPortAudio('Start', paoutput, 0, 0, 1);

% non-duplex 모드에서는 출력 장치를 시작한 뒤 입력 장치를 따로 시작해야 합니다:
if paoutput ~= painput
    % 오디오 캡처를 즉시 시작하고 캡처가 시작될 때까지 기다립니다. 'repetitions'를
    % 0으로 설정하면 수동으로 멈출 때까지 녹음/재생합니다.
    PsychPortAudio('Start', painput, 0, 0, 1);
end

% 이 플래그는 원하는 소리 시작 타이밍/지연을 달성하지 못했음을 나타냅니다.
% 실험 스크립트라면 timingfailed 플래그가 0이 아닐 때 해당 시행을 중단하거나
% 거부합니다:
timingfailed = 0;

% 캡처 장치에서 최소 captureQuantum초 분량의 소리가 준비될 때까지 기다린 뒤
% 빠르게 가져옵니다. captureQuantum은 드라이버가 캡처할 수 있는 최소 소리 데이터
% 양입니다. 더 적게 요청하더라도 최소 이 양만큼은 받게 되며 추가 지연이 있을 수도
% 있습니다:
s = PsychPortAudio('GetStatus', painput);
headroom = 1;
headroom = round(headroom);
captureQuantum = headroom * (s.BufferSize / s.SampleRate);
if verbose > 1
    fprintf('CaptureQuantum (Duty cycle length) is %f msecs, for a buffersize of %i samples.\n', captureQuantum * 1000, s.BufferSize);
end

[audiodata, offset, overflow, capturestart] = PsychPortAudio('GetAudioData', painput, [], captureQuantum);

% 반환값을 검사합니다: audiodata는 최소 headroom * s.BufferSize 샘플이어야 하고,
% offset은 캡처 'Start' 이후 첫 'GetAudioData' 호출이므로 0이어야 합니다.
% overflow는 0이어야 합니다. 그렇지 않으면 시스템이 요청한 지연 설정을 감당하지
% 못하거나 과부하되어 처음 몇 밀리초부터 타이밍이 어긋난 것입니다.
% 'capturestart'에는 반환된 첫 번째 오디오 샘플이 마이크/라인 입력 커넥터에
% 도달한 것으로 추정되는 시간이 들어 있습니다:
if (size(audiodata, 2) < headroom * s.BufferSize) || (offset~=0) || (overflow > 0)
    fprintf('WARNING: SOUND ONSET TIMING SCREWED!! THE SYSTEM IS NOT UP TO THE TASK/OVERLOADED!\n');
    fprintf('Realsize samples %i < Expected size %i? Or offset %i ~= 0 ? Or overflow %i > 0 ?\n', size(audiodata, 2), headroom * s.BufferSize, offset, overflow);
    timingfailed = 1;
end

% 좋습니다. 이제 'capturestart' 시간에 캡처된 첫 오디오 샘플 묶음이
% 'audiodata'에 있습니다. 소리 출력은 현재 제로로 채워진 출력 버퍼에서 제로(=무음)를
% 스피커로 보내고 있으며, 그 버퍼의 첫 제로 샘플은 'playbackstart' 시간에
% 스피커에 도달합니다. 이제 'audiodata' 샘플 묶음을 출력 버퍼에 복사해야 하는데,
% 첫 'audiodata' 샘플이 요청된 지연 시간에 정확히 출력되도록 시작 지점에서의
% 오프셋을 선택해야 합니다.
%
% 첫 샘플은 'capturestart' 시간에 캡처되었고 요청된 출력 지연은 'lat'입니다.
% 따라서 이 첫 샘플의 원하는 재생 시간은...
reqonsettime = capturestart + lat;

% 검사: 요청한 시작 시간 reqonsettime으로 재생 스트림보다 앞서 있나요? 그렇지
% 않으면 시스템이 요청된 'lat' 지연을 달성하지 못하고 늦어집니다!
s = PsychPortAudio('GetStatus', paoutput);
if s.CurrentStreamTime > reqonsettime
    fprintf('WARNING: SOUND ONSET TIMING SCREWED!! THE SYSTEM IS NOT UP TO THE TASK/OVERLOADED!\n');
    fprintf(['Requested onset at time %f seconds, but audio stream is already at time %f seconds\n--> ' ...
            'We will be at least %f msecs too late!\n'], reqonsettime, s.CurrentStreamTime, 1000 * (s.CurrentStreamTime - reqonsettime));
    timingfailed = 2;
end

% 출력 버퍼의 첫 샘플은 'playbackstart' 시간에 재생되므로, 첫 샘플은 출력
% 버퍼 시작 기준으로 다음 시간 오프셋에 놓여야 합니다:
reqtimeoffset = reqonsettime - playbackstart;

% 첫 오디오 샘플을 오디오 출력 버퍼의 'reqtimeoffset' 시간 오프셋에 놓아 거기의
% "무음"을 덮어써야 합니다. 초 단위 오프셋을 샘플 단위 오프셋으로 변환합니다.
% 시스템은 초당 s.SampleRate 샘플을 재생하므로 오디오를 다음 오프셋에 놓아야
% 합니다:
reqsampleoffset = round(reqtimeoffset * s.SampleRate);

if reqsampleoffset < 0
    fprintf('If sound feedback works at all, then extra latency will be at least %f msecs, probably more!\n', 1000 * abs(reqtimeoffset));    
end

% 오프셋이 음수가 아닌, 즉 최소 0이 되도록 합니다:
reqsampleoffset = max(reqsampleoffset, 0);

% 캡처한 audiodata로 출력 버퍼를 샘플 인덱스 'reqsampleoffset'부터 덮어씁니다.
% 이 특수 덮어쓰기 모드를 활성화하려면 'streamingrefill' 플래그를 1로 설정해야
% 합니다. 'underflow' 플래그는 리필을 제때 했는지, 아니면 마지막 순간에 "기차를
% 놓쳤는지"를 알려줍니다. 0이 아니면 놓친 것입니다.
[underflow, nextSampleStartIndex, nextSampleETASecs] = PsychPortAudio('FillBuffer', paoutput, audiodata, 1, reqsampleoffset);

s = PsychPortAudio('GetStatus', paoutput);
if underflow > 0
    fprintf('WARNING: SOUND ONSET TIMING SCREWED!! THE SYSTEM IS NOT UP TO THE TASK/OVERLOADED!\n');
    fprintf(['Requested onset at time %f seconds, but audio stream is already at time %f seconds\n--> ' ...
            'We will lose at least the first %f msecs of the sound signal!\n'], reqonsettime, s.CurrentStreamTime, 1000 * (s.CurrentStreamTime - reqonsettime));
    timingfailed = 3;
end

% 좋습니다. 여기까지 0이 아닌 'timingfailed' 플래그 없이 왔다면, 적어도 처음 몇
% 밀리초의 캡처된 소리는 캡처와 재생 사이에 원하는 'lat' 지연으로 정확히
% 재생되어야 합니다.

% 이제부터는 주기적으로 캡처 장치에서 오디오 데이터 청크를 가져와 출력 장치에
% 넣기만 하면 되며 복잡한 계산이나 트릭은 필요 없습니다. 다만 드롭아웃이나 다른
% 들리는 아티팩트를 피하려면 새 데이터를 충분히 빠르게 넣어야 합니다. 이제 캡처
% 장치에서 가능한 가장 작은 양으로 오디오를 가져와 즉시 출력 버퍼에 추가하는
% 루프를 실행합니다:
updateQuantum = s.BufferSize / s.SampleRate;

% 출력 장치의 현재 상태를 가져옵니다:
s1 = PsychPortAudio('GetStatus', paoutput);

oldcaptureQuantum = -1;
cumoverrun   = 0;
cumunderflow = 0;

% 피드백 루프: ESCape 키를 누를 때까지 실행됩니다 ...
while ~KbCheck
    % 각 루프 반복에서 가져와야 할 소리 데이터 양을 동적으로 조정해 봅니다.
    % 여유가 충분하면 더 큰 청크로 가져와 처리합니다. 더 큰 'captureQuantum'
    % 청크로 가져오면 드라이버가 'GetAudioData' 내 반복 사이에 몇 밀리초 동안
    % "잠들 수" 있어 운영체제와 CPU 부하가 줄어듭니다. 이는 스케줄링과 타이밍
    % 시스템이 매우 부실한 MS-Windows에서 주로 필요합니다:
    captureQuantum = updateQuantum;

    if captureQuantum ~= oldcaptureQuantum
        oldcaptureQuantum = captureQuantum;
        if verbose > 1
            fprintf('Duty cycle adapted to %f msecs...\n', 1000 * captureQuantum);
        end
    end

    % 새로 캡처된 소리 데이터를 가져옵니다 ...
    fetchDelay = GetSecs;
    [audiodata, offset, overrun] = PsychPortAudio('GetAudioData', painput, [], captureQuantum);
    fetchDelay = GetSecs - fetchDelay;
    underflow = 0;

    % ... 그리고 출력 버퍼로 스트리밍합니다:
    while size(audiodata, 2) > 0
        % 버퍼가 실제로 담을 수 있는 양보다 많은 데이터를 넣지 않도록, 즉 최대
        % 용량의 절반을 넘지 않도록 합니다:
        fetch = min(size(audiodata, 2), floor(outbuffersize / 2));
        % 'fetch' 샘플 단위 청크로 데이터를 넣습니다:
        pushdata = audiodata(:, 1:fetch);
        % audiodata는 다음 루프 반복에서 넣을 나머지 데이터입니다:
        audiodata = audiodata(:, fetch+1:end);

        % 스트리밍 버퍼 리필을 수행합니다. 버퍼 크기보다 많이 넣지 않는 한
        % 나머지는 드라이버가 알아서 처리합니다...
        [curunderflow, nextSampleStartIndex, nextSampleETASecs] = PsychPortAudio('FillBuffer', paoutput, pushdata, 1);
        underflow = underflow + curunderflow;
    end

    % 저수준 사운드 하드웨어의 xrun 상태를 확인합니다:
    s1 = PsychPortAudio('GetStatus', paoutput);
    s2 = PsychPortAudio('GetStatus', painput);
    xruns = s1.XRuns + s2.XRuns;

    % 드롭아웃이나 다른 들리는 아티팩트가 있나요?
    if ((overrun + underflow + xruns) > 0) && (timingfailed == 0)
        if verbose > 0
            fprintf('WARNING: SOUND DROPOUTS! THE SYSTEM IS NOT UP TO THE TASK/OVERLOADED!\n');
            fprintf('Run %i: Overruns of capture buffer: %i. Underruns of audio output buffer: %i. Hardware xruns = %i\n', tc, overrun, underflow, xruns);
        end
        timingfailed = 4;
    else
        % fprintf('nextSampleETA - currentStreamtime: %f msecs.\n', 1000 * (nextSampleETASecs - s1.CurrentStreamTime));
    end

    cumoverrun = cumoverrun + overrun;
    cumunderflow = cumunderflow + underflow;

    % 타이밍 샘플 몇 개를 기록합니다:
    tc = tc + 1;
    if tc <= size(tc, 2)
        tstats(:, tc) = [ s1.ElapsedOutSamples ; s1.CurrentStreamTime ; fetchDelay; nextSampleETASecs - s1.CurrentStreamTime];
    end

    % 완료. 다음 반복으로...
end

% KbCheck에 모든 키를 다시 활성화합니다:
RestrictKeysForKbCheck([]);

% 재생 엔진을 중지합니다:
PsychPortAudio('Stop', paoutput, 1);

% 별도의 입력 장치를 쓰는 non-duplex 동작인가요?
if painput ~= paoutput
    % 캡처 엔진을 중지합니다:
    PsychPortAudio('Stop', painput, 1);
end

% 캡처 버퍼를 비웁니다...
PsychPortAudio('GetAudioData', painput);

% 좋습니다, 완료. 모든 엔진을 닫고 종료합니다.
PsychPortAudio('Close');

if timingfailed > 0
    % 실행 중 문제가 있었습니다:
    fprintf('There were timingproblems or audio dropouts during the demo [Condition %i]!\nYour system is not capable of reliable operation at a\n', timingfailed);
    fprintf('requested roundtrip feedback latency of %f msecs.\n\n', 1000 * lat);
    fprintf('\nOverruns of capture buffer: %i. Underruns of audio output buffer: %i. Hardware xruns = %i\n', cumoverrun, cumunderflow, xruns);
else
    fprintf('Requested roundtrip feedback latency of %f msecs seems to have worked. Please double-check with external equipment.\n\n', 1000 * lat);
end

% tstats를 유효한 범위로 잘라냅니다:
fprintf('Total of %i timesamples.\n', tc);
tstats = tstats(:, 1:tc);
tstats(2,:) = tstats(2,:) - tstats(2,1);
tstats(1,:) = tstats(1,:) - tstats(1,1);
[tout(1,:), idx] = unique(tstats(1,:));
tout(2:4,:) = tstats(2:4,idx);
tstats = tout;

% 일부 Octave 환경에서 깨진 qt 플롯에 대한 우회 방법:
if IsOctave && exist('graphics_toolkit')
    try
        graphics_toolkit ('fltk');
    catch
    end
end

% 플롯을 그립니다:
plot(tstats(1,:), tstats(2,:) * 1000, '.', tstats(1,:), tstats(3,:) * 1000, '-', tstats(1,:), tstats(4,:) * 1000, '-');

% 완료.
fprintf('Demo finished, bye!\n');

return;
