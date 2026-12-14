function BasicSoundOutputDemo(repetitions, wavfilename, device)
% BasicSoundOutputDemo([repetitions=0][, wavfilename][, device])
%
% Psychtoolbox의 사운드 출력 드라이버인 PsychPortAudio()의 아주 기본적인
% 사용법을 보여 줍니다. PsychPortAudio는 예전 Psychtoolbox의 SND() 함수와
% sound(), soundsc(), wavplay(), audioplayer() 같은 Matlab의 다른 사운드 출력
% 수단보다 더 낫고, 더 안정적이며, 더 정확한 대체제입니다.
%
% 이 데모는 일반 동작만 보여 주며, 저지연(low-latency) 모드는 다루지 않습니다.
% 저지연 및 고정밀 타이밍 출력에 관한 다른 데모와 테스트가 곧 추가될
% 예정입니다. 저지연이 필요하다면 "help InitializePsychSound"를 꼼꼼히
% 읽어 보거나 포럼에 문의하세요.
% 저지연 모드를 테스트한 결과, 일부 사운드 카드에서는 Linux, OSX, Windows에서
% 1밀리초 미만으로 정확한 소리 시작(onset)과 10msec 미만의 지연이
% 가능했습니다.
%
%
% 선택 인자:
%
% repetitions = 소리를 반복하는 횟수. 0 = 무한 반복(키를 누를 때까지),
% 1 = 한 번 재생, 2 = 두 번 재생, ....
%
% wavfilename = 불러와 재생할 .wav 사운드 파일 이름. 지정하지 않으면
% Matlab에 포함된 고전적인 handel.mat 파일을 사용합니다.
%
% device = 사용할 사운드 카드의 장치 인덱스.
%
% 이 데모는 사운드 파일을 불러와 재생하고, 키를 누를 때까지 기다렸다가
% 멈추고 종료합니다.

% History:
% 06/07/2007 Written (MK)
% 11/07/2018 Allow 'device' selection. (MK)

% PTB-3에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

if nargin < 1 || isempty(repetitions)
    repetitions = 0;
end

% 파일 이름이 주어졌는지 확인합니다:
if nargin < 2
    wavfilename = [];
end

if isempty(wavfilename)
    % 기본 사운드 파일로 이것을 지정합니다. 예전 handel보다 낫습니다.
    % 이제 그 소리는 지겨우니까요.
    wavfilename = [ PsychtoolboxRoot 'PsychDemos' filesep 'SoundFiles' filesep 'funk.wav'];
end

% 파일 시스템에서 WAV 파일을 읽습니다:
[y, freq] = psychwavread(wavfilename);
wavedata = y';
nrchannels = size(wavedata,1); % 행의 개수 == 채널 수.

% 항상 2채널 스테레오 출력을 사용하도록 합니다.
% 왜냐하면 일부 저가형·임베디드 사운드카드는
% 1채널이 아니라 2채널만 지원하고, 데모에서는
% 이런 환경에서도 안정적으로 동작해야 하기 때문입니다.
if nrchannels < 2
    wavedata = [wavedata ; wavedata];
    nrchannels = 2;
end

if nargin < 3
    device = [];
end

% 사운드 드라이버를 기본 초기화합니다:
InitializePsychSound;

% 기본 모드 [] (== 재생 전용)로 오디오 장치를 열고,
% 지연 등급(latencyclass) 0 == 저지연 모드 아님,
% 주파수 freq, 사운드 채널 nrchannels개로 설정합니다.
% 이 호출은 오디오 장치의 핸들을 반환합니다:
try
    % 원하는 'freq' 주파수로 시도합니다:
    pahandle = PsychPortAudio('Open', device, [], 0, freq, nrchannels);
catch
    % 실패했습니다. 장치가 제안하는 기본 주파수로 다시 시도합니다:
    fprintf('\nCould not open device at wanted playback frequency of %i Hz. Will retry with device default frequency.\n', freq);
    fprintf('Sound may sound a bit out of tune, ...\n\n');

    psychlasterror('reset');
    pahandle = PsychPortAudio('Open', device, [], 0, [], nrchannels);
end

% 오디오 재생 버퍼를 오디오 데이터 'wavedata'로 채웁니다:
PsychPortAudio('FillBuffer', pahandle, wavedata);

% 'repetitions'번 반복해 오디오 재생을 시작합니다.
% 즉시(0) 시작하고 재생이 시작될 때까지 기다린 뒤 onset
% 타임스탬프를 반환합니다.
t1 = PsychPortAudio('Start', pahandle, repetitions, 0, 1);

% 키보드의 모든 키가 떼어질 때까지 기다립니다:
KbReleaseWait;

fprintf('Audio playback started, press any key for about 1 second to quit.\n');

lastSample = 0;
lastTime = t1;

% 키를 누를 때까지 짧은 루프를 돕니다:
while ~KbCheck
    % 1초 정도 기다립니다...
    WaitSecs(1);

    % 현재 재생 상태를 조회해 Matlab 창에 출력합니다:
    s = PsychPortAudio('GetStatus', pahandle);
    % tHost = GetSecs;

    % 출력합니다:
    fprintf('\n\nAudio playback started, press any key for about 1 second to quit.\n');
    fprintf('This is some status output of PsychPortAudio:\n');
    disp(s);

    realSampleRate = (s.ElapsedOutSamples - lastSample) / (s.CurrentStreamTime - lastTime);
    fprintf('Measured average samplerate Hz: %f\n', realSampleRate);

    tHost = s.CurrentStreamTime;
    clockDelta = (s.ElapsedOutSamples / s.SampleRate) - (tHost - t1);
    clockRatio = (s.ElapsedOutSamples / s.SampleRate) / (tHost - t1);
    fprintf('Delta between audio hw clock and host clock: %f msecs. Ratio %f.\n', 1000 * clockDelta, clockRatio);
end

% 재생을 중지합니다:
PsychPortAudio('Stop', pahandle);

% 오디오 장치를 닫습니다:
PsychPortAudio('Close', pahandle);

% 완료.
fprintf('Demo finished, bye!\n');
