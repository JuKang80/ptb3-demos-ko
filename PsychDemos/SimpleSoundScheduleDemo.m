function SimpleSoundScheduleDemo
% SimpleSoundScheduleDemo - 사운드 스케줄의 간단한 활용 예를 보여 줍니다.
%
% 이 데모는 PsychPortAudio의 사운드 스케줄(sound schedule) 기능을 아주
% 기본적인 수준에서 보여 줍니다. 1초짜리 비프(beep) 음이 특정 시점에
% 울리도록 순서를 정의합니다. 예를 들어 트리거 이벤트가 일어난 뒤 5초,
% 10초, 15초에 울리게 합니다. 여기서 트리거 이벤트는 키 누름이지만,
% 시각 자극의 시작(onset)이나 외부 트리거 신호의 수신 등 다른 것도
% 될 수 있습니다.
%
% 이 데모는 3개 시행(trial)을 수행하며, 각 시행에서 키 입력을 기다린 뒤
% 3개 비프 음 스케줄을 실행합니다. 3개 시행이 끝나면 종료합니다.
%
% 더 복잡한 활용과 사운드 스케줄 사용법은 BasicSoundScheduleDemo를
% 참고하세요. 오디오 믹싱을 포함한 복합적인 예는
% BasicAMAndMixScheduleDemo를 참고하세요.
%

% History:
% 7-Aug-2013  mk  Written.

% 재생 샘플링 주파수를 48000 Hz로 선택합니다:
freq = 48000;

% 1채널 모노 재생을 선택합니다:
nrchannels = 1;

% 지정한 주파수(freq)와 채널 수로 기본 오디오 장치에서 타이밍 정밀 모드
% 재생용 사운드 장치 'pahandle'을 엽니다:
InitializePsychSound;
pahandle = PsychPortAudio('Open', [], [], [], freq, nrchannels);

% 기본 오디오 버퍼를 1초 길이의 500 Hz 비프 음으로 채웁니다:
snddata = MakeBeep(500, 1, freq);
PsychPortAudio('FillBuffer', pahandle, snddata);

% 재생할 소리 "재생 목록"을 정의할 수 있도록 사운드 스케줄 사용을 켭니다:
PsychPortAudio('UseSchedule', pahandle, 1);

% 재생 'Start' 시점 기준의 상대적인 소리 시작 시간(onset)을 정의합니다:
% 첫 소리는 아래의 'triggerTime'에서 5초 뒤, 두 번째 소리는 10초 뒤,
% 세 번째 소리는 15초 뒤에 재생됩니다:
soundTimes = [5, 10, 15];
soundTimes = sort(soundTimes);

% 첫 번째 소리의 soundTimes(1)은 'triggerTime' 기준 상대 지연으로 바꾸고,
% 이후 소리들은 diff() 연산으로 바로 앞 소리 기준의 상대 지연으로 바꿉니다:
delaysound = [soundTimes(1) , diff(soundTimes)];

% 이전 소리의 요청된 시작 시각 기준으로 시간 지연(timed delay)을 사용하도록 정의합니다:
delayCmd = -(1+8);

% 기준 시각에서 delaySound(1)초 뒤에 오디오 버퍼의 소리를 재생합니다:
PsychPortAudio('AddToSchedule', pahandle, delayCmd, delaysound(1));
PsychPortAudio('AddToSchedule', pahandle, 0);

% 이전 소리가 시작된 뒤 delaySound(2)초 후에 다음 소리를 재생합니다:
PsychPortAudio('AddToSchedule', pahandle, delayCmd, delaysound(2));
PsychPortAudio('AddToSchedule', pahandle, 0);

% 이전 소리가 시작된 뒤 delaySound(3)초 후에 다음 소리를 재생합니다:
PsychPortAudio('AddToSchedule', pahandle, delayCmd, delaysound(3));
PsychPortAudio('AddToSchedule', pahandle, 0);

% 3개 시행을 반복합니다:
for trial = 1:3
    % 트리거 신호를 기다립니다. 시각 자극 onset을 위한 Screen('flip',...)일
    % 수도 있으며, 이 신호가 일어난 시각을 기준 시각 'triggerTime'으로 삼습니다:
    fprintf('Hit a key to start audio schedule for trial %i.\n', trial);
    triggerTime = KbStrokeWait;
    
    % 'triggerTime' 기준 시각으로 오디오 스케줄을 시작합니다:
    PsychPortAudio('Start', pahandle, [], triggerTime);
    
    % 사운드 스케줄 재생이 끝날 때까지 기다립니다:
    fprintf('Waiting for audio schedule to finish playing.\n');
    PsychPortAudio('Stop', pahandle, 3);
    
    % 다른 시행에서 다시 쓸 수 있도록 스케줄을 되감습니다:
    PsychPortAudio('UseSchedule', pahandle, 3);
end

% 세션을 마치고 드라이버를 닫습니다:
PsychPortAudio('Close', pahandle);

return;
