function BasicSoundInputDemo(wavfilename, voicetrigger, maxsecs, device, reqlatencyclass, channels)
% BasicSoundInputDemo([wavfilename][, voicetrigger=0][, maxsecs=inf][, device][, reqlatencyclass][, channels=2])
%
% 새로운 Psychtoolbox 사운드 드라이버인 PsychPortAudio()를 사용해
% 오디오를 캡처(녹음)하는 아주 기본적인 사용법을 보여줍니다.
%
% 기본 녹음 장치에서 소리를 캡처하며, 원한다면 녹음을 시작하기 전에
% 진폭이 일정 임계값을 넘을 때까지 기다릴 수도 있습니다. 녹음이 끝나면
% 녹음된 소리를 기본 출력 장치로 재생합니다. 캡처하는 동안 녹음된
% 소리의 파형 데이터가 Matlab figure 창에 그래프로 표시됩니다.
%
% 이 데모는 일반 동작만 보여 주며 저지연(low-latency) 모드는 다루지 않습니다.
% 저지연 및 고정밀 타이밍 출력을 위한 추가 데모와 테스트는 곧
% 추가될 예정입니다. 저지연이 필요하다면 "help
% InitializePsychSound"를 꼼꼼히 읽어 보거나 포럼에 문의하세요.
%
% 선택적 인수:
%
% wavfilename = 녹음한 소리를 저장할 .wav 사운드 파일의 이름.
%               생략하면 소리를 파일 시스템에 저장하지 않습니다.
% 
% voicetrigger = 0이 아닌 임계값으로 설정하면, 드라이버는 소리 신호가
%                지정한 voicetrigger 임계값을 넘을 때까지 기다렸다가
%                오디오 데이터 캡처를 시작합니다.
%
% maxsecs      = 캡처할 소리의 최대 길이(초). 기본값은
%                무한대이며, 키를 누를 때까지 계속 녹음합니다.
%
% device       = 사용할 오디오 카드의 장치 인덱스. 생략하면 자동으로
%                선택됩니다.
%
% reqlatencyclass = 오디오 캡처에 사용할 reqlatencyclass 매개변수를
%                   덮어씁니다. 생략하면 저지연·고정밀 타이밍을 위한
%                   표준 값 []을 사용합니다.
%
% channels     = 사용할 입력 및 출력 채널 수. 기본값은 2입니다.
%

% History:
% 06/30/2007 Written (MK)
% 08/10/2008 Add some sound onset time calculation for the fun of it. (MK)
% 11/07/2018 Auto select samplerate, use low-latency, workaround Octave plotting,
%            allow 'device' selection. Cosmetic. (MK)

% PTB-3에서 실행 중인지 확인합니다. 아니면 중단합니다.
PsychDefaultSetup(1);

% 파일 이름이 주어졌나요?
if nargin < 1
    wavfilename = [];
end

if nargin < 2
    voicetrigger = [];
end

if isempty(voicetrigger)
    voicetrigger = 0;
end

if nargin < 3
    maxsecs = [];
end

if isempty(maxsecs)
    maxsecs = inf;
end

if nargin < 4
    device = [];
end

if nargin < 5
    reqlatencyclass = [];
end

% 특정 reqlatencyclass를 요청하지 않았지만 voicetrigger를 사용하려는 경우에는
% 정확한 타임스탬프와 낮은 지연을 위해 레벨 2(장치 독점 액세스)로 올립니다:
if isempty(reqlatencyclass) && (voicetrigger > 0)
    reqlatencyclass = 2;
end

if nargin < 6 || isempty(channels)
    channels = 2;
end

% 일부 Octave 환경에서 qt 플롯이 깨지는 문제를 우회합니다:
if IsOctave && exist('graphics_toolkit') %#ok<EXIST>
    try
        graphics_toolkit ('fltk');
    catch
    end
end

% 키보드의 모든 키가 눌림 해제될 때까지 기다립니다:
RestrictKeysForKbCheck(KbName('ESCAPE'));
KbReleaseWait;

% 사운드 드라이버의 기본 초기화를 수행합니다:
InitializePsychSound(double(reqlatencyclass > 1));

% 오디오 장치 'device'를 모드 2(오디오 캡처 전용)로, 요구 지연 등급
% 'reqlatencyclass'와 함께, 오디오 장치의 기본 권장 샘플링 주파수 및
% 스테레오 캡처용 'channels' 사운드 채널로 엽니다. 이 함수는 오디오 장치
% 핸들을 반환합니다:
pahandle = PsychPortAudio('Open', device, 2, reqlatencyclass, [], channels);

% 실제로 사용 중인 주파수를 가져옵니다:
s = PsychPortAudio('GetStatus', pahandle);
freq = s.SampleRate;

% 10초 분량의 내부 오디오 녹음 버퍼를 미리 할당합니다:
PsychPortAudio('GetAudioData', pahandle, 10);

% 오디오 캡처를 즉시 시작하고 캡처가 시작될 때까지 기다립니다.
% 'repetitions' 개수를 0으로 설정했으므로,
% 즉 녹음을 직접 멈출 때까지 계속 녹음합니다.
PsychPortAudio('Start', pahandle, 0, 0, 1);

fprintf('Audio capture started, press any key for about 1 second to quit.\n');

% VoiceTrigger로 시작할까요?
if voicetrigger > 0
    % 예. 오디오 데이터를 가져와 임계값과 비교합니다:
    level = 0;

    % 트리거 임계값보다 낮은 동안 반복합니다:
    while level < voicetrigger
        % 현재 오디오 데이터를 가져옵니다:
        [audiodata, offset, ~, tCaptureStart] = PsychPortAudio('GetAudioData', pahandle);

        % 이 데이터 청크에서 신호 진폭의 최댓값을 계산합니다:
        if ~isempty(audiodata)
            level = max(abs(audiodata(1,:)));
        else
            level = 0;
        end

        % 트리거 임계값보다 낮은가요?
        if level < voicetrigger
            % 다음 스캔 전에 잠시 기다립니다:
            WaitSecs(0.0001);
        end
    end

    % 좋습니다. 마지막으로 가져온 청크가 임계값을 넘었습니다!
    % 임계값을 처음 넘은 샘플의 정확한 위치를 찾습니다.
    idx = min(find(abs(audiodata(1,:)) >= voicetrigger)); %#ok<MXFND>

    % 트리거 샘플부터 캡처된 데이터로 recordedaudio 벡터를 초기화합니다:
    recordedaudio = audiodata(:, idx:end);

    % 재미 삼아 GetSecs 기준 시간으로 신호 시작 시각을 계산합니다:
    tOnset = tCaptureStart + ((offset + idx - 1) / freq);

    fprintf('Estimated signal onset time is %f secs, this is %f msecs after start of capture.\n', tOnset, (tOnset - tCaptureStart)*1000);
else
    % 빈 사운드 벡터로 시작합니다:
    recordedaudio = [];
end

% SampleRate에 접근하기 위해 상태를 한 번 가져옵니다:
s = PsychPortAudio('GetStatus', pahandle);

% 키를 누를 때까지 짧은 루프를 돕니다:
while ~KbCheck && ((length(recordedaudio) / s.SampleRate) < maxsecs)
    % 1초 기다립니다...
    WaitSecs(1);

    % 현재 캡처 상태를 조회해 Matlab 창에 출력합니다:
    s = PsychPortAudio('GetStatus', pahandle);

    % 출력합니다:
    fprintf('\n\nAudio capture started, press any key for about 1 second to quit.\n');
    fprintf('This is some status output of PsychPortAudio:\n');
    disp(s);

    % 드라이버 내부 ringbuffer에 대기 중인 오디오 데이터를 가져옵니다:
    audiodata = PsychPortAudio('GetAudioData', pahandle);
    nrsamples = size(audiodata, 2);

    % 재미 삼아 그래프로 그려 봅니다:
    if channels > 1
        plot(1:nrsamples, audiodata(1,:), 'r', 1:nrsamples, audiodata(2,:), 'b');
    else
        plot(1:nrsamples, audiodata(1,:), 'r');
    end
    drawnow;

    % 전체 사운드 벡터에 이어 붙입니다:
    recordedaudio = [recordedaudio audiodata]; %#ok<AGROW>
end

% 캡처를 중지합니다:
PsychPortAudio('Stop', pahandle);

% 캡처 엔진에 남아 있는 모든 데이터를 얻기 위해 마지막으로 한 번 더 가져옵니다:
audiodata = PsychPortAudio('GetAudioData', pahandle);

% 전체 사운드 벡터에 이어 붙입니다:
recordedaudio = [recordedaudio audiodata];

% 오디오 장치를 닫습니다:
PsychPortAudio('Close', pahandle);

RestrictKeysForKbCheck([]);

% 녹음한 소리를 wav 파일로 저장할까요?
if ~isempty(wavfilename)
    psychwavwrite(transpose(recordedaudio), freq, 16, wavfilename)
end

% 녹음한 데이터를 재생합니다. 'device'를 출력용으로 열고 녹음된 소리
% 데이터를 출력 버퍼에 넣습니다:
pahandle = PsychPortAudio('Open', device, 1, 0, freq, channels);
PsychPortAudio('FillBuffer', pahandle, recordedaudio);

% 즉시 재생을 시작하고 시작을 기다린 뒤 한 번 재생합니다:
PsychPortAudio('Start', pahandle, 1, 0, 1);

% 재생이 끝날 때까지 기다린 뒤 엔진을 중지합니다:
PsychPortAudio('Stop', pahandle, 1);

% 오디오 장치를 닫습니다:
PsychPortAudio('Close', pahandle);

% 완료.
fprintf('Demo finished, bye!\n');
