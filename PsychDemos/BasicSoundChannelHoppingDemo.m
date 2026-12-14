function BasicSoundChannelHoppingDemo(nrChannels, device)
% BasicSoundChannelHoppingDemo([nrChannels][, device])
%
% 다채널 사운드 카드를 출력용으로 연 다음, audio slave 장치를 이용해 모노 비프
% 음을 audio 출력 채널마다 차례로 출력하면서 사운드 카드의 모든 스피커/출력
% 채널을 "sweeping" 또는 "hopping"합니다.
%
% 키를 누르고 있으면 종료합니다.
%
% 선택 매개변수:
%
% nrChannels = 순회할 채널 수입니다. 'device'를 생략하면 nrChannels개의 출력
% 채널을 가진 첫 번째 적합한 audio 장치를 열려고 시도합니다.
%
% device = 선택할 사운드 장치 인덱스입니다. 생략하면 'nrChannels'에 맞는 'device'를
% 선택하고, 'nrChannels'와 'device'를 모두 생략하면 첫 번째 audio 장치를 선택합니다.
%

% History:
% 02-Oct-22 mk  Written.

    if nargin < 1
        nrChannels = [];
    end

    if nargin < 2
        device = [];
    end

    % 사운드 초기화:
    InitializePsychSound;

    % nrChannels가 지정되었다면 해당 채널 수에 맞는 장치를 찾아봅니다:
    if isempty(device) && ~isempty(nrChannels)
        devs = PsychPortAudio('GetDevices');
        for i=1:length(devs)
            if devs(i).NrOutputChannels == nrChannels
                device = devs(i).DeviceIndex;
                break;
            end
        end
    end

    % 'device'를 재생 마스터(1+8)로 열고, 기본 주파수 []에서 요청한 'nrChannels'로,
    % 높은 타이밍 정밀도 / 낮은 지연 시간 모드 1로 설정합니다:
    pamaster = PsychPortAudio('Open', device, 1+8, 1, [], nrChannels);

    % 시작합니다. 마스터 장치는 스스로 소리를 재생하지 않고, 실행된 slave 장치가
    % 제공하는 소리만 재생합니다:
    PsychPortAudio('Start', pamaster);

    % 최종적으로 어떤 장치가 선택되었는지 확인합니다:
    status = PsychPortAudio('GetStatus', pamaster);
    devinfo = PsychPortAudio('GetDevices', [], status.OutDeviceIndex);
    fprintf('\nWill use following output device:\n');
    disp(devinfo);

    % 사용자가 nrChannels를 이미 지정하지 않았다면, 장치가 실제로 가진 채널 수를
    % 사용합니다:
    if isempty(nrChannels)
        nrChannels = devinfo.NrOutputChannels;
    end

    % 1초 길이의 400 Hz 모노 비프 음을 만듭니다. bufferHandle을 통해 어느 [] audio 장치에서도
    % 사용할 수 있습니다:
    bufferHandle = PsychPortAudio('CreateBuffer', [], 0.8 * MakeBeep(400, 1, status.SampleRate));

    fprintf('\nStarting infinite channel hopping loop over %i channels. Press and hold any key to exit.\n', nrChannels);

    % 이제 실제 작업을 시작합니다 - "trial loop"
    KbReleaseWait;
    while ~KbCheck
        % 모든 출력 채널을 훑습니다:
        for i=1:nrChannels
            % 마스터 채널 i에 연결된 모노 출력용 paout을 엽니다:
            % 참고: 이 방법은 빠르지만, nrChannels개의 paout 장치를 따로 열어
            % 각각 마스터 채널에 연결하고 준비한 뒤, trial loop 안에서 원하는
            % 장치 하나에만 'Start'를 호출할 수도 있습니다. OpenSlave->FillBuffer->...->Close를
            % 매번 반복하는 대신 말이죠...
            paout = PsychPortAudio('OpenSlave', pamaster, 1, 1, i);
            PsychPortAudio('FillBuffer', paout, bufferHandle);

            % 재생을 시작하고 시작을 기다립니다:
            PsychPortAudio('Start', paout, 1, [], 1);

            % 재생이 끝날 때까지 기다립니다:
            PsychPortAudio('Stop', paout, 1);

            % 장치를 닫습니다:
            PsychPortAudio('Close', paout);

            % 키를 누르지 않았다면 다음 스피커로 넘어갑니다:
            if KbCheck
                break;
            end
        end
    end

    % 모든 audio 장치를 닫습니다:
    PsychPortAudio('Close');
    fprintf('Done. Bye!\n');
end
