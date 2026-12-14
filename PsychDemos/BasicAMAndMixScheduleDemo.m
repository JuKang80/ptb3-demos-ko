function BasicAMAndMixScheduleDemo(device)
% BasicAMAndMixScheduleDemo([device])
%
% 사운드 스케줄(sound schedule), 볼륨 제어, 진폭 변조(AM), 여러 음성의
% 오디오 믹싱을 기본적으로 사용하는 방법을 보여 주는 데모입니다.
%
% 사용법: BasicAMAndMixScheduleDemo([device]);
%
% 사운드 스케줄의 더 발전된 활용이나 다른 예는 BasicSoundScheduleDemo를
% 참고하세요. 믹싱, 변조기(modulator) 등의 더 발전된 사용법은
% BasicMultiTrackAudioRecorderDemo를 참고하세요.
%
% 이 데모는 마스터-슬레이브(master-slave) 오디오 장치를 사용해 여러 음성을
% 재생하고 여러 사운드를 한데 섞는 방법을 보여 줍니다. 슬레이브별 볼륨과
% 마스터 볼륨을 수동으로 제어하는 방법, 서로 다른 슬레이브 오디오 장치에
% AM(진폭 변조)을 적용하는 방법, 서로 다른 장치와 AM 변조를 동기화하는
% 방법도 보여 줍니다. 또한 사운드 스케줄을 사용해 서로 다른 사운드 사이의
% 정밀한 타이밍으로 반복되는 사운드 시퀀스를 구현하는 방법도 다룹니다.
%

% History:
% 25.04.2010   mk  Written.
% 07.11.2018   mk  Auto-Select samplerate, allow device specification, cleanup.

if nargin < 1
    device = [];
end

KbName('UnifyKeyNames');
leftArrow = KbName('LeftArrow');
rightArrow = KbName('RightArrow');
upArrow = KbName('UpArrow');
downArrow = KbName('DownArrow');
escape = KbName('ESCAPE');

% 사운드 드라이버를 초기화합니다:
InitializePsychSound;

% 실제 사운드카드 'device'를 마스터 장치(+8)로, 재생 전용(+1)으로 엽니다.
% 표준 저지연·고 타이밍 정밀도 모드, 2채널, 기본 주파수를 사용합니다:
nrchannels = 2;
sugLat = [];

if IsARM
    % ARM 프로세서, 아마도 RaspberryPi SoC입니다. Pi는 데스크톱 PC의
    % 저지연 설정을 감당하기 어렵기 때문에 설정을 더 너그럽게 잡습니다:
    sugLat = 0.025;
    fprintf('Choosing a high suggestedLatencySecs setting of 25 msecs to account for lower performing ARM SoC.\n');
end

pamaster = PsychPortAudio('Open', device, 1+8, 1, [], nrchannels, [], sugLat);

% 실제로 사용 중인 주파수를 가져옵니다:
s = PsychPortAudio('GetStatus', pamaster);
freq = s.SampleRate;

% 마스터를 즉시 시작하고 시동이 걸릴 때까지 기다립니다. 세션이 끝날 때까지
% 마스터는 멈추지 않습니다.
PsychPortAudio('Start', pamaster, 0, 0, 1);

% 마스터의 masterVolume을 설정합니다. 이 볼륨은 연결된 모든 사운드 장치에
% 영향을 줍니다. 듣는 사람의 귀가 터지지 않도록 0.5로 설정합니다...
PsychPortAudio('Volume', pamaster, 0.5);

% 재생용(+1) 슬레이브 오디오 장치 두 개를 마스터와 같은 주파수, 채널 수
% 등으로 만듭니다. 두 장치를 마스터에 연결합니다. 마스터의 같은 사운드
% 채널(실제로는 같은 단일 채널)에 연결되므로 두 장치의 오디오 출력은 서로
% 섞입니다:
pasound1 = PsychPortAudio('OpenSlave', pamaster, 1);
pasound2 = PsychPortAudio('OpenSlave', pamaster, 1);

% 각 장치에 비프 톤을 붙입니다. pasound1에는 500 Hz 1초 톤, pasound2에는
% 750 Hz 1초 톤을 줍니다:
sound1 = MakeBeep(500, 1.0, freq);
sound2 = MakeBeep(750, 1.0, freq);
sound3 = MakeBeep(1000, 1.0, freq);

% 항상 2채널 스테레오 출력을 사용하도록 합니다.
% 왜일까요? 일부 저가형·임베디드 사운드카드는 1채널이 아니라 2채널만
% 지원하기 때문에, 데모가 어디서나 안정적으로 동작하게 하려는 것입니다.
sound1 = [sound1 ; sound1];
sound2 = [sound2 ; sound2];
sound3 = [sound3 ; sound3];

% 세 가지 사운드로 미리 채운 오디오 버퍼를 만듭니다:
pabuffer1 = PsychPortAudio('CreateBuffer', [], sound1);
pabuffer2 = PsychPortAudio('CreateBuffer', [], sound2);
pabuffer3 = PsychPortAudio('CreateBuffer', [], sound3);

% 사운드 스케줄 데모: 세 사운드 버퍼를 무한 반복 재생하는 사운드 스케줄
% ("재생 목록")을 만듭니다. 각 사운드는 이전 사운드의 재생 시작 시점부터
% 2초 뒤에 재생됩니다. 사운드 자체의 길이는 1초이므로, 1번 사운드 1초,
% 1초 침묵, 2번 사운드 1초, 1초 침묵, 3번 사운드 1초, 1초 침묵, 다시 1번
% 사운드... 순으로 들려야 합니다.
% 스케줄은 정확히 6개의 슬롯으로 구성되며, 멈출 때까지 무한히 반복됩니다:
PsychPortAudio('UseSchedule', pasound1, 1, 6);

% 슬롯의 이 명령 코드는 다음 슬롯을 처리하기 전에 잠시 쉬도록(+1) 합니다.
% (+16)은 가장 최근에 재생을 시작한 soundbuffer로부터 지정한 초만큼
% 시간이 지날 때까지 기다리라는 뜻입니다. 따라서 연속된 사운드 버퍼의
% 재생 사이 간격을 상대적으로 정의합니다.
% 사용할 수 있는 명령 코드는 더 있습니다(자세한 내용은 PsychPortAudio의
% AddToSchedule을 참고하세요). 다른 종류의 타이밍도 가능하지만 이 데모에서는
% 크게 의미가 없습니다.
cmdCode = 1 + 16;

% 1번 사운드 버퍼를 추가합니다. 끝에 있는 특별한 '1' 플래그는 이 명령을
% 스케줄에서 삭제하지 않고 남겨 두어 스케줄이 반복될 때마다 다시 실행하라는
% 뜻입니다:
PsychPortAudio('AddToSchedule', pasound1, pabuffer1, [], [], [], [], 1);

% 1번 사운드 버퍼의 재생이 시작된 정확히 2.0초 뒤에 다음 버퍼를 재생하도록
% pasound1에 지시합니다:
PsychPortAudio('AddToSchedule', pasound1, -cmdCode, 2.0, [], [], [], 1);

% 2번 사운드 버퍼를 추가합니다:
PsychPortAudio('AddToSchedule', pasound1, pabuffer2, [], [], [], [], 1);

% 1번 사운드 버퍼의 재생이 시작된 정확히 2.0초 뒤에 다음 버퍼를 재생하도록
% pasound1에 지시합니다:
PsychPortAudio('AddToSchedule', pasound1, -cmdCode, 2.0, [], [], [], 1);

% 3번 사운드 버퍼를 추가합니다:
PsychPortAudio('AddToSchedule', pasound1, pabuffer3, [], [], [], [], 1);

% 1번 사운드 버퍼의 재생이 시작된 정확히 2.0초 뒤에 다음 버퍼를 재생하도록
% pasound1에 지시합니다:
PsychPortAudio('AddToSchedule', pasound1, -cmdCode, 2.0, [], [], [], 1);

fprintf('Starting sound playback 3 seconds from now...\n');
tStart = PsychPortAudio('Start', pasound1, 0, GetSecs + 3, 1);
fprintf('Started! Will add some AM modulation of first tone at start of 3rd repetition...\n');

% pasound1의 신호를 이득 변조(gain-modulate)하는 AM 변조기(+32)를 만듭니다.
% 즉 진폭 변조를 수행합니다. 변조는 pamodulator1이 활성 상태일 때만
% 일어나며, 멈추면 변조가 적용되지 않습니다:
pamodulator1 = PsychPortAudio('OpenSlave', pasound1, 32);

% 'envelope1' 사운드는 8 Hz 주파수의 1초 신호이며, 'freq' Hz 샘플링레이트를
% 가진 재생 장치용으로 만든 것입니다:
envelope1 = (1 + MakeBeep(8, 1, freq)) / 2;

% 'CreateBuffer'를 쓰지 않고 pamodulator1의 표준 사운드 버퍼에 직접
% 채워 봅니다. 기분 전환 삼아:
PsychPortAudio('FillBuffer', pamodulator1, [envelope1; envelope1]);

% pamodulator1에도 반복 스케줄을 정의합니다. 이번에는 슬롯이 2개뿐입니다.
% 첫 번째 슬롯은 'FillBuffer'로 채운 버퍼 0의 1초 AM 변조 신호를 재생하고,
% 두 번째 슬롯은 변조 신호 시작 후 6초가 지날 때까지 쉬는 역할을 합니다.
% 이렇게 하면 1초짜리 변조가 6초마다 반복됩니다. pamodulator1의 6초 주기가
% pasound1의 6초 사운드 시퀀스 주기와 같기 때문에 두 신호는 위상 고정되어,
% 사실상 pasound1에서 같은 1초 구간의 사운드가 변조됩니다:
PsychPortAudio('UseSchedule', pamodulator1, 1, 2);
PsychPortAudio('AddToSchedule', pamodulator1, 0, [], [], [], [], 1);
PsychPortAudio('AddToSchedule', pamodulator1, -cmdCode, 6.0, [], [], [], 1);

% 변조 스케줄이 준비되었습니다. pasound1이 재생 중인 3음 시퀀스의 세 번째
% 전체 반복부터 변조를 시작하려고 합니다. 3음 시퀀스 하나는 6초가 걸리고
% 시퀀스의 첫 반복이 'tStart'에서 시작했으므로, 세 번째 반복은
% tThirdRep = tStart + 2 * 6초에서 시작해야 합니다. pamodulator1의 시작을
% 목표 시각 tThirdRep에 맞춰 예약합니다. 그러면 세 번째 전체 반복부터
% 1번음을 변조하고, 멈출 때까지 반복됩니다:
tThirdRep = tStart + 2 * 6;

% AM을 무한 반복으로 시작하도록 예약합니다. 실제로 시작될 때까지 기다립니다:
PsychPortAudio('Start', pamodulator1, 0, tThirdRep, 1);

fprintf('Press any key to continue.\n');
KbStrokeWait;

% 변조를 즉시 중지합니다. 그러면 시퀀스가 다시 일정한 최대 볼륨으로
% 출력됩니다:
PsychPortAudio('Stop', pamodulator1);
fprintf('Back to full-blast unmodulated sequence!\n');

% 이번에는 세 톤 각각의 시작(onset)과 끝(offset)을 부드럽게 만들기 위해
% 사인 곡선 AM 변조를 만듭니다. 귀에 더 듣기 좋습니다 :-)
%
% 각 AM 엔벨로프(envelope)는 다시 1초 길이며, 주기가 2초인 반복 패턴을
% 선택합니다. 이렇게 하면 3음 시퀀스가 6초 동안 재생될 때마다 2초 주기의
% 변조 시퀀스가 3번 반복되어, 3음 시퀀스에 위상 고정된 채 세 톤 각각을
% 알맞게 변조합니다:

% 엔벨로프를 다시 정의합니다. 1초 동안 0.0에서 1.0까지 부드럽게 올라갔다가
% 다시 1.0에서 0.0으로 내려갑니다:
envelope2 = sin((0:1/freq:1) * pi);

% 'CreateBuffer'를 쓰지 않고 pamodulator1의 표준 사운드 버퍼에 직접
% 채워 봅니다. 기분 전환 삼아:
PsychPortAudio('FillBuffer', pamodulator1, [envelope2; envelope2]);

% 2슬롯 스케줄을 지우고 초기화합니다:
PsychPortAudio('UseSchedule', pamodulator1, 2);

% 1초짜리 엔벨로프:
PsychPortAudio('AddToSchedule', pamodulator1, 0, [], [], [], [], 1);

% 2초마다 재생을 다시 시작해 총 주기를 2초로 만듭니다:
PsychPortAudio('AddToSchedule', pamodulator1, -cmdCode, 2.0, [], [], [], 1);

% 새 스케줄은 새 3음 시퀀스가 시작되는 시점에 맞춰 시작하는 것이 가장
% 좋습니다. 시퀀스에서 현재 어디쯤인지 알 수 없지만, 시퀀스가 마지막으로
% 반복을 시작한 시점을 조회할 수 있습니다. 이 값은 pasound1 장치의
% status.StartTime 필드에 저장되어 있습니다.
% 원하는 기준 타임스탬프를 얻으려면 첫 번째 톤의 재생이 다시 시작될 때까지
% 기다려야 합니다. 이 이벤트를 폴링합니다:
while 1
    status = PsychPortAudio('GetStatus', pasound1);
    % 6슬롯마다 다시 1번 톤에 해당하며, status.Active가 참이어야 재생 중입니다:
    if (mod(status.SchedulePosition, 6) == 0) && (status.Active)
        % 찾았습니다! 이제 status.startTime은 현재 3음 시퀀스의 시작 시각을
        % 나타냅니다:
        break;
    end

    % 아직 아닙니다. 조금 기다렸다가 다시 시도합니다:
    WaitSecs('YieldSecs', 0.1);
end

% 변조기를 두 반복만큼 늦춰 시작합니다. 즉 현재 6초 주기를 마치고, 한 번 더
% 재생한 다음 변조를 시작합니다. 간단하게 처리하려고 이렇게 하며, 우연히
% 다음 반복 시작에 아주 가까워서 마감 시간을 놓치는 일을 걱정하지 않아도
% 됩니다:
tModStart = status.StartTime + 2 * 6;

PsychPortAudio('Start', pamodulator1, 0, tModStart);

fprintf('Will start soft modulation of each tone %f seconds from now at %f seconds.\n', tModStart - GetSecs, tModStart);
fprintf('This is %f seconds since start.\n', tModStart - tStart);

fprintf('Press any key to continue.\n');
KbStrokeWait;

% 이제 두 번째 pasound 장치를 믹스에 추가합니다. 이 장치는 백색 소음
% (white noise)을 재생하며, 마찬가지로 낮은 주파수로 엔벨로프 변조됩니다:

% -1 ~ +1 범위의 5초 분량 난수 소음:
noise = 2 * rand(1, 5 * freq) - 1;

% pasound2의 표준 버퍼에 채웁니다...
PsychPortAudio('FillBuffer', pasound2, [noise ; noise]);

% pamodulator2용 전용 AM 변조기도 만듭니다:
pamodulator2 = PsychPortAudio('OpenSlave', pasound2, 32);

% pamodulator1의 부드러운 엔벨로프를 느리게 만든 버전으로 채웁니다.
% 엔벨로프를 다시 정의합니다. 6초 동안 0.2에서 1.0으로 부드럽게 올라갔다가
% 다시 1.0에서 0.2로 내려갑니다:
envelope3 = 0.2 + 0.8 * sin((0:1/(freq*6):1) * pi);

% 'CreateBuffer'를 쓰지 않고 pamodulator2의 표준 사운드 버퍼에 직접
% 채워 봅니다. 기분 전환 삼아:
PsychPortAudio('FillBuffer', pamodulator2, [envelope3 ; envelope3]);

% pasound2와 pamodulator2에는 스케줄을 사용하지 않습니다. 앞에서 이미 해
% 보았기 때문입니다. 대신 둘 다 무한 반복으로 설정해 시작합니다. 첫 번째
% 백색 소음 샘플이 재생되는 순간부터 변조가 부드럽게 시작되도록 두 장치를
% 정확히 같은 시각에 시작해야 합니다. GetSecs + 0.5초처럼 미래의 아무
% 시점이나 골라도 되지만, 재미 삼아 pasound1의 시퀀스에 동기화해 다시
% 시작합니다. 앞에서 쓴 방법을 그대로 재활용합니다. 6슬롯 스케줄 전체의
% 가장 최근 반복이 시작된 뒤 두 반복째에 시작합니다.
% 원하는 기준 타임스탬프를 얻으려면 첫 번째 톤의 재생이 다시 시작될 때까지
% 기다려야 합니다. 이 이벤트를 폴링합니다:
while 1
    status = PsychPortAudio('GetStatus', pasound1);
    % 6슬롯마다 다시 1번 톤에 해당하며, status.Active가 참이어야 재생 중입니다:
    if (mod(status.SchedulePosition, 6) == 0) && (status.Active)
        % 찾았습니다! 이제 status.startTime은 현재 3음 시퀀스의 시작 시각을
        % 나타냅니다:
        break;
    end

    % 아직 아닙니다. 조금 기다렸다가 다시 시도합니다:
    WaitSecs('YieldSecs', 0.1);
end
tModStart = status.StartTime + 2 * 6;

fprintf('Will start additional modulated random noise %f seconds from now.\n', tModStart - GetSecs);
fprintf('Should start at onset of first tone of the 3-tone sequence.\n');

% pamodulator2의 시작을 tModStart에 예약하고 무한 반복으로 설정합니다:
PsychPortAudio('Start', pamodulator2, 0, tModStart);

% pasound2의 시작도 tModStart에 예약하고 무한 반복으로 설정합니다.
% 시작이 실제로 일어날 때까지 기다렸다가 시작 시각을 받아 옵니다. 그냥
% 할 수 있어서 해 봅니다...
tNoiseStart = PsychPortAudio('Start', pasound2, 0, tModStart, 1);

fprintf('Started at system time %f seconds. Feel the breeze?\n\n', tNoiseStart);
fprintf('Press ESCAPE key to continue, arrow keys to manually change relative volumes.\n');
while 1
    [secs, keyCode] = KbStrokeWait;
    if keyCode(escape)
        break;
    end

    if keyCode(leftArrow)
        vs = max(PsychPortAudio('Volume', pasound1) - 0.1, 0);
        PsychPortAudio('Volume', pasound1, vs);
    end

    if keyCode(rightArrow)
        vs = min(PsychPortAudio('Volume', pasound1) + 0.1, 10);
        PsychPortAudio('Volume', pasound1, vs);
    end

    if keyCode(downArrow)
        vs = max(PsychPortAudio('Volume', pasound2) - 0.1, 0);
        PsychPortAudio('Volume', pasound2, vs);
    end

    if keyCode(upArrow)
        vs = min(PsychPortAudio('Volume', pasound2) + 0.1, 10);
        PsychPortAudio('Volume', pasound2, vs);
    end
end

% 사운드 사이클 중 하나가 정확히 끝나는 지점에서 pasound1을 멈추겠습니다.
% 다음 사이클의 시작을 찾습니다:
while 1
    status = PsychPortAudio('GetStatus', pasound1);
    % 6슬롯마다 다시 1번 톤에 해당하며, status.Active가 참이어야 재생 중입니다:
    if (mod(status.SchedulePosition, 6) == 0) && (status.Active)
        % 찾았습니다! 이제 status.startTime은 현재 3음 시퀀스의 시작 시각을
        % 나타냅니다:
        break;
    end

    % 아직 아닙니다. 조금 기다렸다가 다시 시도합니다:
    WaitSecs('YieldSecs', 0.1);
end

% 시작 시각으로부터 정확히 6초 뒤를 중지 시각으로 계산합니다:
tStop = status.StartTime + 6;

fprintf('Will stop tones at end of this 3-tone sequence.\n');

% 시각 'tStop'에 멈추도록 요청합니다(플래그 3). 실제로 멈출 때까지
% 기다립니다(플래그 1). 여기서는 'waitForEndOfPlayback' 플래그를 1로 하거나
% 'repetition' 파라미터를 쓰면 동작하지 않는다는 점에 유의하세요. 스케줄이
% 연결되어 있고, 이 파라미터들은 스케줄과 함께 쓸 수 없기 때문입니다...
PsychPortAudio('Stop', pasound1, 3, 1, [], tStop);

% 이제 변조할 사운드가 없으므로 변조기를 즉시 멈출 수 있습니다:
PsychPortAudio('Stop', pamodulator1);

fprintf('3-Tone sequence over. Now softly fading out the breeze over about 10 seconds...\n');

% 1000단계로 볼륨을 서서히 내려 약 10초에 걸쳐 산들바람 소음을 수동으로
% 페이드아웃합니다. 0.01초마다 1단계씩 내립니다:
vs = PsychPortAudio('Volume', pasound2);
for v = vs:-0.001:0
    % pasound2에 줄어든 새 masterVolume을 적용합니다:
    PsychPortAudio('Volume', pasound2, v);
    WaitSecs(0.01);
end

% 이제 완전히 음소거되었습니다. 사운드 장치와 변조기를 모두 즉시 멈춥니다:
PsychPortAudio('Stop', pasound2);
PsychPortAudio('Stop', pamodulator2);

% 끝났습니다. 모두 멈추고 조용해졌습니다. 모든 장치를 닫고 리소스를
% 해제한 뒤 드라이버를 종료합니다:
PsychPortAudio('Close');
fprintf('Finished. Bye!\n');

return;
