function SimpleVoiceTriggerDemo(triggerlevel, device)
% SimpleVoiceTriggerDemo([triggerlevel=0.1][, device])
%
% 새로운 Psychtoolbox 사운드 드라이버 PsychPortAudio()로 "voice trigger"를
% 구현하는 아주 기본적인 사용법을 시연합니다. 이 데모는 실제로 "voice
% response time"만 수집하며 응답 자체는 저장하지 않습니다. 응답과 함께
% 사운드 벡터를 실제로 가져와 저장하는 방법은 BasicSoundInputDemo를
% 참고하세요.
%
% 어쨌든 사운드 하드웨어의 타이밍이 올바른지 외부 측정 장비로 *반드시*
% 검증해야 합니다. 예를 들어 PsychPortAudioTimingTest 스크립트(또는 간단한
% 테스트라면 AudioFeedbackLatencyTest)와 함께 사용하면 됩니다. 시스템
% 소프트웨어, 하드웨어 또는 Psychtoolbox 설치를 크게 변경한 뒤 한 번만
% 하면 되지만, 이런 검증을 피할 만한 합리적인 방법은 전혀 없습니다!
%
% 이를 위한 두 가지 방법이 시연되어 있습니다. 자세한 내용은 이 파일의
% 소스 코드를 읽어 보세요.
%
% 방법 I:
%
% "response window"는 5초로 고정됩니다. 응답을 일찍 하든 늦게 하든 하지
% 않든 한 trial은 항상 5초 동안 지속됩니다.
%
%
% 방법 II:
%
% 기본 녹음 장치에서 소리를 캡처하며, 진폭이 'triggerlevel'을 초과할
% 때까지 기다립니다.
%
% triggerlevel을 초과하면 사운드 캡처가 멈추고, 시스템 시간 기준의 추정된
% "voice onset" 시각을 반환합니다.
%

% History:
% 08/10/2008 Written (MK)
% 11/07/2018 Auto select samplerate, allow 'device' selection. Cosmetic. (MK)

if nargin < 1 || isempty(triggerlevel)
    triggerlevel = 0.1;
    fprintf('No "triggerlevel" argument in range 0.0 to 1.0 provided: Will use default of 0.1...\n\n');
end

if nargin < 2
    device = [];
end

% 사운드 드라이버를 기본 초기화합니다:
InitializePsychSound(1);

% 오디오 장치를 엽니다. mode 2(== 오디오 캡처만 수행), latencyclass 2
% (== low-latency mode), 기본 주파수, 스테레오 캡처용 2개 사운드 채널을
% 사용합니다. 필요한 latency는 꽤 큰 20msec로 설정합니다. 왜일까요?
% 여기서는 실제로 low-latency가 필요하지 않고, 최대의 타이밍 정밀도를
% 얻기 위해 low-latency 동작 모드만 필요하기 때문입니다. 따라서
% low-latency mode를 요청하되 요구 조건은 20msec로 완화합니다.
%
% 오디오 장치에 대한 핸들을 반환합니다:
pahandle = PsychPortAudio('Open', device, 2, 2, [], 2, [], 0.02);

% 실제로 사용 중인 주파수를 확인합니다:
s = PsychPortAudio('GetStatus', pahandle);
freq = s.SampleRate;

fprintf('\n\nPART I - Simple "offline" response collection at end of trial.\n');
fprintf('Each trials response period lasts 5 seconds...\n\n');

% 첫 번째 방법: 아주 단순한 방법
% 응답 수집 기간(trial 길이)이 고정되어 있고, 스크립트가 voice onset에
% 어떤 식으로든 반응할 필요가 없다면 적합합니다. 즉, "voice trigger"가
% 실제로 무언가를 트리거하지 않고 onset timestamp만 관심 대상인 경우입니다.
%
% 이 경우 trial 시작 시점에 고정되고 충분한 용량의 사운드 버퍼로 녹음을
% 시작하기만 하면 됩니다. trial(또는 응답 기간)이 끝나면 녹음을 멈추고
% 버퍼에서 모든 오디오 데이터를 가져와(녹음이 정확히 언제 시작되었는지에
% 대한 timestamp 포함) 간단한 Matlab thresholding 코드로 사운드 데이터
% 벡터에서 threshold를 넘는 첫 번째 sample, 즉 응답 onset sample을
% 찾습니다. 그다음 sample 인덱스를 녹음 시작 기준의 상대 시간으로 변환하고
% 녹음의 절대 시작 시간에 더해 voice onset의 절대 시스템 시간을 구합니다.
% 이 값을 로그로 남기거나 Screen('Flip'), GetSecs 등에서 얻은 다른
% timestamp와 비교해 reaction time을 계산할 수 있습니다.

% 내부 오디오 녹음 버퍼를 넉넉하게 10초 용량으로 미리 할당합니다.
% 약 5초면 충분하지만 넉넉히 잡아 둡니다...
PsychPortAudio('GetAudioData', pahandle, 10);

% 5개 trial을 수행합니다:
for trial = 1:5
    % 오디오 캡처를 즉시 시작하고 캡처가 시작되기를 기다립니다. 'repetitions'
    % 횟수를 0으로 설정했으므로 녹음을 수동으로 멈출 때까지 계속 녹음합니다.
    PsychPortAudio('Start', pahandle, 0, 0, 1);

    % 사용자에게 소리를 지르라고 안내합니다:
    fprintf('Make noise! Make noise!          ');
    tStim = GetSecs;

    % 사용자가 소리를 지를 시간을 주기 위해 약 5초 기다립니다:
    WaitSecs(5);

    % 사운드 캡처를 멈춥니다. 응답 기간이 끝났습니다.
    PsychPortAudio('Stop', pahandle);

    % 약 5초 분량의 audiodata를 한 번에 모두 가져옵니다:
    [audiodata offset overflow tCaptureStart]= PsychPortAudio('GetAudioData', pahandle);

    % 좋습니다, 마지막으로 가져온 chunk가 threshold를 넘었습니다!
    % threshold를 넘는 첫 번째 sample의 정확한 위치를 찾습니다.
    idx = min(find(abs(sum(audiodata)) >= triggerlevel)); %#ok<MXFND>

    % 응답이 있었나요?
    if isempty(idx)
        fprintf('No response at all within 5 seconds?!?\n\n');
    else
        % 절대 event 시각을 계산합니다:
        tOnset = tCaptureStart + ((offset + idx - 1) / freq);

        % RT를 출력합니다:
        fprintf('---> Reaction time is %f milliseconds.\n', (tOnset - tStim)*1000);
    end

    % 2초 뒤 다음 trial을 시작합니다:
    WaitSecs(2);
end

% 방법 I을 마쳤습니다. 이제 오디오 장치를 닫아야 하지만, 대신 이 스크립트
% 끝에서 닫겠습니다...

% =========================================================================

% 두 번째 방법: 조금 더 정교한 방법
% 원리는 방법 I과 같지만, 이제는 trial 끝에서 전체 오디오 데이터 chunk를
% 한꺼번에 분석하지 않고, 작은 사운드 데이터 chunk를 연속으로 주기적으로
% 가져와 분석하는 polling loop를 구현합니다. 이렇게 하면 voice onset
% timestamp가 확보되는 즉시 응답 수집 / 자극 제시 / 그 밖의 작업을 멈출 수
% 있습니다 --> voice trigger가 스크립트에서 실제로 어떤 동작을 트리거할 수
% 있습니다! 또한 작은 오디오 데이터 chunk만 처리하므로 응답 수집을
% "무한히" 할 수 있으며, 전체 응답 수집 시간이 사용 가능한 메모리 등에
% 의해 제한되지 않습니다.
fprintf('\n\nPART II - The saga continues... This time with a polling method.\n\n');

% 10개 trial을 수행합니다:
for trial = 1:10
    % 내부 오디오 녹음 버퍼를 넉넉하게 10초 용량으로 미리 할당합니다:
    PsychPortAudio('GetAudioData', pahandle, 10);

    % 오디오 캡처를 즉시 시작하고 캡처가 시작되기를 기다립니다. 'repetitions'
    % 횟수를 0으로 설정했으므로 녹음을 수동으로 멈출 때까지 계속 녹음합니다.
    PsychPortAudio('Start', pahandle, 0, 0, 1);

    % 사용자에게 소리를 지르라고 안내합니다:
    fprintf('Make noise! Make noise!          ');
    tStim = GetSecs;

    % 충분히 큰 소리 이벤트가 캡처될 때까지 polling loop에서 기다립니다:
    level = 0;

    % trigger threshold 아래에 있는 동안 반복합니다:
    while level < triggerlevel
        % 현재 audiodata를 가져옵니다:
        [audiodata offset overflow tCaptureStart]= PsychPortAudio('GetAudioData', pahandle);

        % 이 데이터 chunk의 최대 신호 진폭을 계산합니다:
        if ~isempty(audiodata)
            level = max(abs(sum(audiodata)));
        else
            level = 0;
        end

        % trigger threshold 아래인가요?
        if level < triggerlevel
            % 다음 스캔까지 5밀리초 기다립니다:
            WaitSecs(0.005);
        end
    end

    % 좋습니다, 마지막으로 가져온 chunk가 threshold를 넘었습니다!
    % threshold를 넘는 첫 번째 sample의 정확한 위치를 찾습니다.
    idx = min(find(abs(sum(audiodata)) >= triggerlevel)); %#ok<MXFND>

    % 절대 event 시각을 계산합니다:
    tOnset = tCaptureStart + ((offset + idx - 1) / freq);

    % 사운드 캡처를 멈춥니다:
    PsychPortAudio('Stop', pahandle);

    % 버퍼에 남은 모든 오디오 데이터를 가져옵니다. 다음 trial 전에
    % 버퍼가 비어 있어야 합니다:
    PsychPortAudio('GetAudioData', pahandle);

    % RT를 출력합니다:
    fprintf('---> Reaction time is %f milliseconds.\n', (tOnset - tStim)*1000);

    % 2초 뒤 다음 trial을 시작합니다:
    WaitSecs(2);
end

% 오디오 장치를 닫습니다:
PsychPortAudio('Close', pahandle);

% 완료.
fprintf('Demo finished, bye!\n');

return;
