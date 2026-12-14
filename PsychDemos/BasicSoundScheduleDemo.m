function BasicSoundScheduleDemo(wavfilenames, device)
% BasicSoundScheduleDemo([wavfilenames][, device])
%
% 이 데모는 두 가지를 보여 줍니다:
%
% - PsychPortAudio의 오디오 스케줄(audio schedule)을 사용해 서로 다른 여러
% 사운드의 재생 순서를 미리 프로그래밍하는 방법과, 재생 중에 스케줄에 새
% 사운드를 동적으로 추가하는 방법. 일반적인 오디오 플레이어 앱(iTunes나
% iPod 등)의 "재생 목록"과 비슷합니다.
%
% - 세션을 시작하기 전에 미리 채워 둔 오디오 버퍼(audio buffer) 여러 개를
% 만들고 사용하는 방법. 이렇게 하면 실험을 시작하기 전에 필요한 모든
% 사운드를 빠른 재생과 낮은 메모리 사용에 최적화된 형식으로 메모리에 미리
% 로드할 수 있습니다. 시각 영역의 Screen()에서 텍스처(texture)나 offscreen
% 창(offscreen window)을 쓰는 개념과 비슷합니다.
%
% 선택적 인수:
%
% wavfilenames = 로드해 재생할 .wav 사운드 파일의 이름, 또는 여러 파일 이름을
% 담은 cell 배열. 지정하지 않으면 Psychtoolbox에 기본으로 제공되는 사운드
% 파일이 로드됩니다.
%
% device = 사용할 사운드카드의 장치 인덱스.
%
%
% 데모는 먼저 모든 사운드 파일을 로드하고, 가능하면 동일한 샘플링레이트로
% 리샘플링합니다. 그다음 각 파일의 처음 1초를 재생합니다. 이후 대화형
% 모드로 들어갑니다. F1 - F10 키나 아무 글쇠 키를 누르면 재생할 파일을
% 선택할 수 있고, 다른 아무 키나 누르면 대화형 루프를 종료합니다. 대화형
% 루프가 끝나면 사운드 파일의 일부를 다른 방법으로 약 2회 반복 재생합니다.
% 그리고 데모를 종료합니다.
%

% History:
% 04/09/2009  mk Written.
% 18-Jul-2015 mk Remove switch of 'RunMode' to 1, as 1 is the default since
%                quite a while.
% 07-Nov-2018 mk Auto-Select playback frequency, allow device selection, cosmetic.

% PTB-3에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% 대화형 루프에 사용할 키 매핑을 설정합니다:
KbName('UnifyKeyNames');
for i=1:10
    key(i) = KbName(sprintf('F%i', i)); %#ok<AGROW>
end
for i=11:11+25
    key(i) = KbName(sprintf('%s', char('a' + i - 11))); %#ok<AGROW>
end

keyspace = KbName('space');

% 파일 이름이 제공되었나요?
if nargin < 1
    wavfilenames = [];
end

if isempty(wavfilenames)
    % 사운드 파일이 제공되지 않았습니다. 기본 사운드를 로드합니다:
    sounddir = [ PsychtoolboxRoot 'PsychDemos' filesep 'SoundFiles' filesep ];

    % MK의 컴퓨터에서는 특별한 사운드를 준비해 두었습니다 ;-)
    if exist([PsychHomeDir 'Music/StarTrekSounds/'], 'dir')
        sounddir = [ PsychHomeDir 'Music/StarTrekSounds/' ];
    end

    infilenames = dir( [ sounddir '*.wav' ] );
    infilenames.name;

    for i=1:length(infilenames)
        wavfilenames{i} = [ sounddir infilenames(i).name ];
    end
end
nfiles = length(wavfilenames);

if nargin < 2
    device = [];
end

% 간단하게 하기 위해 항상 2채널로 초기화합니다:
nrchannels = 2;

% 사운드 드라이버의 기본 초기화를 수행합니다:
InitializePsychSound;

suggestedLatencySecs = [];
if IsARM
    % ARM 프로세서, 아마 RaspberryPi SoC일 것입니다. Intel PC의 저지연 설정을
    % 감당하기 어려우므로 더 관대하게 설정합니다:
    suggestedLatencySecs = 0.025;
    fprintf('Choosing a high suggestedLatencySecs setting of 25 msecs to account for lower performing ARM SoC.\n');
end

% 기본 모드 [] (== 재생만), 요구 지연 클래스 1 == 표준 저지연 모드,
% 기본 재생 주파수, 그리고 'nrchannels'개의 사운드 출력 채널로 오디오
% 'device'를 엽니다. 오디오 장치 핸들 'pahandle'을 반환합니다:
pahandle = PsychPortAudio('Open', device, [], 1, [], nrchannels, [], suggestedLatencySecs);

% 실제 재생에 사용 중인 주파수를 가져옵니다:
s = PsychPortAudio('GetStatus', pahandle);
freq = s.SampleRate;

% 리샘플링 함수가 있나요? Octave에서는 이를 위해 'signal' 툴박스를
% 로드해야 합니다:
if IsOctave
    try
        pkg load signal;
    catch
    end
end

if exist('resample')
    % 있음: 필요하면 재생 샘플링레이트 'freq'로 리샘플링합니다:
    doresample = 1
else
    % 'freq'와 주파수가 다른 wav 파일은 리샘플링할 수 없으므로 너무 빠르게
    % 또는 너무 느리게 재생됩니다:
    doresample = 0
end

% 모든 사운드 파일을 읽고, 읽은 사운드 파일마다 동적 오디오 버퍼를 하나
% 만들고 채웁니다:
buffer = [];
j = 0;

for i=1:nfiles
    try
        % 읽을 수 없는 사운드 파일을 만나도 중단하지 않도록 합니다. try-catch
        % 절로 처리합니다...
        [audiodata, infreq] = psychwavread(char(wavfilenames(i)));
        dontskip = 1;
    catch
        fprintf('Failed to read and add file %s. Skipped.\n', char(wavfilenames(i)));
        dontskip = 0;
        psychlasterror
        psychlasterror('reset');
    end

    if dontskip
        j = j + 1;

        if doresample
            % 리샘플링이 지원됩니다. 필요한지 확인합니다:
            if infreq ~= freq
                % 대상 주파수 'freq'로 리샘플링해야 합니다:
                fprintf('Resampling from %i Hz to %i Hz... ', infreq, freq);
                audiodata = resample(audiodata, freq, infreq);
            end
        end

        [samplecount, ninchannels] = size(audiodata);
        audiodata = repmat(transpose(audiodata), nrchannels / ninchannels, 1);

        buffer(end+1) = PsychPortAudio('CreateBuffer', [], audiodata); %#ok<AGROW>
        [fpath, fname] = fileparts(char(wavfilenames(j)));
        fprintf('Filling audiobuffer handle %i with soundfile %s ...\n', buffer(j), fname);
    end
end

% 사용 가능한 사운드 개수를 다시 계산합니다:
nfiles = length(buffer);

% 사운드 스케줄 사용을 활성화합니다. 기본 크기의 스케줄을 만들며, 현재
% 기본값은 128개 슬롯입니다. 이제부터 드라이버는
% PsychPortAudio('FillBuffer')로 저장한 사운드를 더 이상 재생하지 않습니다.
% 대신 PsychPortAudio('AddToSchedule')를 연달아 호출해 "재생 목록" 또는
% 스케줄을 정의해야 합니다. 그러면 드라이버는 스케줄에 정의된 모든 사운드를
% 하나씩 차례로 재생하며 스케줄 끝에 도달할 때까지 이 스케줄을 처리합니다.
% 스케줄이 이미 재생 중인 상태에서도 새 항목을 추가할 수 있습니다.
PsychPortAudio('UseSchedule', pahandle, 1);

% 초기 재생 순서를 구성합니다. 시작용으로 각 버퍼를 한 번씩 재생합니다:
for i=1:nfiles
    % buffer(i)를 startSample 0.0초부터 endSample 1.0초까지 재생합니다.
    % 각 사운드 버퍼를 1회 반복 재생합니다...
    PsychPortAudio('AddToSchedule', pahandle, buffer(i), 1, 0.0, 1.0, 1);
end

% 명령 창에 문자가 입력되지 않도록 막습니다:
ListenChar(-1);

fprintf('\nReady. Press any key to start...\n\n\n');

% 키 입력 하나를 기다립니다:
KbStrokeWait;

% 정의된 스케줄의 오디오 재생을 시작합니다. 사운드 스케줄을 사용할 때는
% 'repetitions' 매개변수가 무시되므로 이 매개변수를 지정하지 않습니다.
% 스케줄을 반복하려면 제때에 새 슬롯으로 다시 채우거나, 스케줄 크기를
% 적절히 선택해 자동으로 반복되게 해야 합니다. 왜 이런 제한이 있을까요?
% 프로그래밍 오류에 대한 안전장치이기 때문입니다. 이 제한이 없으면 작은
% 프로그래밍 실수로도 무한 재생 루프가 쉽게 생겨, 사운드 재생을 끝낼 수
% 없어 시스템을 되살리려고 Matlab/Octave를 강제 종료해야 할 수 있습니다.
% 앞으로 더 나은 보호 방법을 구현할 수 있게 되면 이후 드라이버 릴리스에서
% 이 제한이 해제될 수도 있습니다.
%
% 즉시 재생을 시작하고(0) 재생이 시작될 때까지 기다립니다:
PsychPortAudio('Start', pahandle, [], 0, 1);

fprintf('Audio playback started: Press key F1 to F10 or any letter key for a sound, any other key to quit.\n');

% 짧은 대화형 루프에 머뭅니다:
notprinted = 1;
while 1
    % 현재 재생 상태를 조회합니다:
    s = PsychPortAudio('GetStatus', pahandle);

    % 키보드 입력이 있나요?
    [down, secs, keyCode] = KbCheck;
    if down
        % 있음. 반응합니다:
        kc = min(find(keyCode)); %#ok<MXFND>
        kc = find(key == kc);
        if ~isempty(kc)
            % 배열 'key'에 있는 키(F1~F10 또는 글쇠 키)가 눌렸습니다.
            % 오디오 버퍼 핸들로 매핑합니다:
            kc = mod(kc - 1, nfiles) + 1;
            fprintf('KEY %s pressed: Playing buffer %i\n', KbName(min(find(keyCode))), buffer(kc)); %#ok<MXFND>
            KbReleaseWait;

            % 엔진이 아직 스케줄로 실행 중인가요?
            if s.Active == 0
                % 스케줄이 끝나 엔진이 멈췄습니다. 새 슬롯을 추가하기 전에
                % 먼저 기존 슬롯을 삭제해야 합니다. 즉, 스케줄을
                % 초기화합니다:
                PsychPortAudio('UseSchedule', pahandle, 2);
            end

            % 실행 중이거나 멈춰서 초기화된 빈 스케줄에 사용자가 선택한
            % 버퍼의 재생 요청을 새 슬롯으로 추가합니다. 이번에는 전체 사운드
            % 버퍼를 1회 반복 재생하도록 선택합니다:
            PsychPortAudio('AddToSchedule', pahandle, buffer(kc), 1, 0, [], 1);

            % 엔진이 멈춰 있었다면 다시 시작해야 합니다:
            if s.Active == 0
                PsychPortAudio('Start', pahandle, [], 0, 1);
                notprinted = 1;
            end
        else
            % Space 키가 눌렸고 엔진이 멈춰 있나요?
            if keyCode(keyspace) && (s.Active == 0)
                % 스케줄을 준비 상태로 초기화하고, 현재 스케줄 전체의 사운드
                % 재생을 다시 시작합니다:
                PsychPortAudio('UseSchedule', pahandle, 3);
                PsychPortAudio('Start', pahandle, [], 0, 1);
                notprinted = 1;
                KbReleaseWait;
            else
                % 다른(알 수 없는) 키가 눌렸습니다. 대화형 루프를
                % 종료합니다.
                break;
            end
        end
    else
        % 키가 눌리지 않았습니다. 사용자에게 피드백을 줍니다:
        if (s.Active == 0) && (notprinted == 1)
            fprintf('Audio playback paused: Press key F1 to F10 or any letter key for a sound, SPACE for replay, or any other key to quit.\n');
            notprinted = 0;
        end
    end

    % 다음 상태 및 키 조회 전에 잠시 기다립니다. 'YieldSecs' 옵션은
    % WaitSecs에게 이 대기가 1밀리초 단위까지 정확할 필요가 없고 어느 정도
    % 타이밍 여유를 허용한다고 알려 줍니다. 이 여유 덕분에 시스템 부하를
    % 줄일 수 있습니다:
    WaitSecs('YieldSecs', 0.05);
end

% 대화형 루프 종료.
ListenChar(0);

% 재생 중지: 즉시 중지하되 중지가 완료될 때까지 기다립니다:
PsychPortAudio('Stop', pahandle, 0, 1);

% 이제 비대화형인 또 다른 작은 오디오 버퍼 데모입니다:
fprintf('\n\nFillBuffer test: Using multibuffers without schedule, but as sources for streaming refill...\n');

% 스케줄을 비활성화하고 삭제합니다. 표준 단일 재생 버퍼 동작으로 돌아가며,
% 'FillBuffer' 또는 'RefillBuffer' 명령으로 단일 기본 재생 버퍼에 재생할
% 사운드를 지정할 수 있습니다:
PsychPortAudio('UseSchedule', pahandle, 0);

% 재생 버퍼를 buffer(1)의 내용으로 채웁니다:
PsychPortAudio('FillBuffer', pahandle, buffer(1));

% 지금부터 2초 뒤에 재생을 시작하고, 2회 반복하며, 시작될 때까지
% 기다립니다:
PsychPortAudio('Start', pahandle, 2, GetSecs + 2, 1);

% buffer(2)의 내용으로 스트리밍 리필을 수행합니다. 현재 재생 중인 사운드
% 스트림에 내용을 이어 붙입니다:
PsychPortAudio('FillBuffer', pahandle, buffer(2), 1);

% buffer(4)의 내용으로 스트리밍 리필을 수행합니다:
PsychPortAudio('FillBuffer', pahandle, buffer(4), 1);

% 재생이 끝날 때까지 기다린 뒤 중지합니다:
PsychPortAudio('Stop', pahandle, 1);

% 동적 오디오 버퍼를 모두 삭제합니다:
PsychPortAudio('DeleteBuffer');

% 오디오 장치를 닫고 드라이버를 종료합니다:
PsychPortAudio('Close');
fprintf('\n\nDone. Bye!\n\n');

return;
