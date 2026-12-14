function BasicSoundPhaseShiftDemo(showit, targetChannel)
% BasicSoundPhaseShiftDemo([showit=1][, targetChannel=1])
%
% 위상 이동된 사인 톤을 재생하는 방법을 보여 줍니다. 위상 이동은 동적으로
% 조절할 수 있으며, 위상 이동을 바꾸는 동안에도 들리는 아티팩트가 없습니다.
%
% 이 데모는 PsychPortAudio의 실시간 믹싱과 약간의 삼각 함수 계산을 이용해
% 상대 진폭이 다른 코사인 파와 사인 파 한 쌍의 가중합으로부터 위상을
% 선택할 수 있는 코사인 파를 실시간으로 합성합니다.
%
% 사인 파는 한 사운드 채널에 넣습니다. 같은 주파수이지만 90도 위상 이동된
% 코사인 파는 다른 사운드 채널에 넣습니다. 두 사운드 채널은 PsychPortAudio가
% 실시간으로 함께 믹싱하며, 두 채널 각각의 상대 볼륨(== 진폭 ==
% 믹스 가중치)을 조절할 수 있고, 이 2채널 가중 믹스의 결과는 실제
% 사운드카드의 2번째 오디오 출력 채널로 출력되어 같은 주파수의 합성된
% 위상 이동 코사인 파를 만듭니다. 상대 채널 볼륨을 바꾸면 아티팩트나
% 불연속 없이 실시간으로 출력 코사인 파의 위상 이동이 바뀝니다. 적절한
% 상대 볼륨 레벨은 원하는 위상 이동으로부터 계산되며, 수학의 마법으로
% 내부 하위 함수 updatePhase()에서 설정합니다.
%
% 'targetChannel' == 1이면 두 번째 기준 사인 파가 사운드카드의 1번 오디오
% 채널로 출력되므로, 두 스피커/변환기를 구동해 한쪽이 다른 쪽 스피커/변환기
% 기준으로 위상 이동된 사인 파를 출력하게 할 수 있습니다. 테스트 목적으로
% 'targetChannel' == 2로 설정하면 기준 사인 파와 위상 이동된 코사인 파를
% 둘 다 출력 스피커 채널 2에 믹싱해, 기준 사인 파와 위상 이동된 사인 파
% 사이의 잠재적인 건설적/파괴적 간섭을 시뮬레이션할 수 있습니다.
% 'showit' == 1로 설정하면 두 사운드카드 채널로 보내는 오디오 신호를
% 캡처해 Psychtoolbox onscreen 창에 시각화합니다. 이는 설명을 돕고 기본
% 디버깅에 유용합니다. 실제 청각 실험을 하려면 'targetChannel' == 1로 두고
% 외부 마이크와 오실로그래프(oscillograph)를 사용해 PsychPortAudio,
% Psychtoolbox 및 컴퓨터와 독립적으로 오디오 출력이 제대로 나오는지
% 확인하세요.
%
% 이 기능의 한 활용 사례는 다음 링크에 설명된 연구들입니다...
% https://psychtoolbox.discourse.group/t/can-i-change-the-phase-of-a-sine-wave-with-psychportaudio/4086
% ...더 구체적으로는 공기 전도(air conduction)와 골 전도(bone conduction)에
% 관한 다음과 같은 실험입니다:
%
% https://www.researchgate.net/publication/6535047_Simultaneous_cancellation_of_air_and_bone_conduction_tones_at_two_frequencies_Extension_of_the_famous_experiment_by_von_Bekesy
%
% 여기서 사용하는 pafixedsine 및 pashiftsine 슬레이브 장치에 AM 변조기
% 슬레이브 장치를 연결해 신호의 진폭 변조(AM)를 적용하는 방법은
% BasicAMAndMixScheduleDemo를 참고하세요. 적절한 AM 엔벨로프 값의 시계열을
% 사용하면 출력 사인 파를 게이팅(gating)할 수 있습니다.
%
% 이 데모는 유료 지원 요청으로 후원받았습니다. 감사합니다!
%
% 사용법:
%
% ESCAPE 키로 데모를 종료합니다.
%
% 좌우 커서 키로 위상 이동을 대화형으로 조절할 수 있습니다.
%
% 선택적 매개변수:
%
% 'showit' 1로 설정하면 실제 출력 신호를 시각화합니다. 채널 1은 빨간색,
%          채널 2는 초록색입니다. 기본값은 1이며 출력을 표시합니다.
%
% 'targetChannel' 고정 위상 기준 신호를 어느 채널로 출력할까요?
%                 1 = 채널 1(기본값). 2 = 채널 2로 출력하면 위상 이동된
%                 신호와 같은 채널로 출력되므로, 두 신호는 항상 채널 2로
%                 가는 2번째 신호의 위상 이동에 따라 건설적 간섭 또는
%                 파괴적 간섭을 보여 줍니다.

% History:
% 29-Oct-2021 mk  Written.

  if nargin < 1 || isempty(showit)
    showit = 1;
  end

  if nargin < 2 || isempty(targetChannel)
    targetChannel = 1;
  else
    if ~ismember(targetChannel, [1,2])
      error('targetChannel argument must be 1 or 2.');
    end
  end

  % 기본값을 설정합니다:
  PsychDefaultSetup(2);

  % 조작 키를 정의합니다:
  ESCAPE = KbName('ESCAPE');
  leftArrow = KbName('LeftArrow');
  rightArrow = KbName('RightArrow');

  % 사운드 드라이버의 기본 초기화를 수행합니다:
  InitializePsychSound;

  % 실제 사운드카드에서 사용할 물리 채널 수:
  nrchannels = 2;

  % 파의 주파수:
  freq = 500;

  % 코사인 파의 초기 위상 이동(도 단위):
  phase = 90;

  % 재생(1)을 위해 실제 사운드카드를 마스터 모드(8) = (1+8)로 열고
  % 시작합니다. 저지연 및 높은 타이밍 정밀도(1), 장치의 자동 선택 기본 []
  % 샘플링 레이트를 사용하며, 슬레이브에서 믹싱된 사운드를 'nrchannels'개의
  % 물리 출력 채널로 소비하고 출력합니다:
  pamaster = PsychPortAudio('Open', [], 1 + 8, 1, [], nrchannels);

  % 자동 선택된 samplingRate를 조회합니다:
  status = PsychPortAudio('GetStatus', pamaster);
  samplingRate = status.SampleRate;

  % freq Hz 사인 파가 한 번 이상 반복되는 사운드 버퍼의 최소 길이
  % 'wavedur'(초)를 계산합니다. 길이가 정해진 사운드 신호를 원한다면
  % (예를 들어 AM 변조기 슬레이브 장치로 AM 엔벨로프 함수를 적용하는 것
  % 같은 일을 허용하려면) wavedur를 전체 사운드 벡터의 원하는 사운드
  % 지속 시간으로 설정하면 됩니다. 여기서는 메모리 효율을 위한 것입니다...
  %
  % 최소 지속 시간 'wavedur'에 대해, 한 주기가 정수가 아닌 샘플 수를
  % 필요로 할 경우 샘플 수가 정수가 되도록 (코)사인 파의 여러 주기를
  % 반복 생성하기 위해 wavedur를 늘리세요. 특히 도움이 되지 않더라도
  % 시각화나 디버깅/추론에 도움이 될 수 있습니다. 예를 들어 'freq' 500 Hz와
  % samplingRate 44100 samples/sec 조합에서 이 if 문이 실행되는데, 이때
  % 사인 파의 한 주기는 88.2 샘플, 즉 정수가 아닌 샘플 수를 필요로 합니다.
  % 파를 5번 반복하면 wavedur * 5가 되어 결국 88.2 * 5 = 441 샘플이 되고,
  % 짝수 개의 샘플을 가진 하나의 사운드 재생 버퍼가 만들어집니다.
  wavedur = 1 / freq;
  nsamples = wavedur * samplingRate;
  if rem(nsamples, 1)
    wavedur = wavedur * 1 / rem(nsamples, 1);
  end

  % sin() 및 cos() 함수의 입력 벡터 'support'를 정의합니다. 'samplingRate'
  % 샘플링 레이트로 'freq' Hz 순수 사인 톤을 재생합니다. 'wavedur' 길이의
  % 파형을 만들기 때문에 사인/코사인의 전체 주기가 맞아떨어져, 무한 루프
  % 재생 시 벡터의 시작과 끝에 불연속이 없습니다. 신호를 어떤 엔벨로프
  % 함수로 진폭 변조하려면, 한 주기만 반복하는 것이 아니라 진폭 엔벨로프의
  % 전체 신호 지속 시간을 덮을 만큼 충분히 반복하는 더 긴 'support' 벡터를
  % 만들어야 합니다:
  support = 2 * pi * freq * (0:round(wavedur * samplingRate-1)) / samplingRate;

  if showit
    paoutputcapture = PsychPortAudio('OpenSlave', pamaster, 2 + 64);
    PsychPortAudio('GetAudioData', paoutputcapture, 1);
    PsychPortAudio('Start', paoutputcapture);
    win = PsychImaging('OpenWindow', 0, 0, [0, 0, Screen('Windowsize', 0), 200], [], [], [], [], [], kPsychGUIWindow + kPsychGUIWindowWMPositioned);
  end

  % 마스터를 시작하고 시작을 기다린(1) 뒤, 사운드 시작 시각을 startTime에
  % 반환합니다. 이후 슬레이브의 타이밍, 볼륨, 내용은 독립적으로 제어할 수
  % 있습니다:
  startTime = PsychPortAudio('Start', pamaster, [], [], 1);

  % freq Hz 고정 사인 톤을 무한 지속(1)으로 재생할 슬레이브 장치를 만듭니다.
  % 실제 사운드카드의 'targetChannel'(targetChannel) 오디오 채널을 통해
  % 하나의 오디오 채널(1)을 출력합니다:
  pafixedsine = PsychPortAudio('OpenSlave', pamaster, 1, 1, targetChannel);

  % freq Hz 사인 톤:
  PsychPortAudio('FillBuffer', pafixedsine, 0.5 * sin(support));

  % 1초 사운드 신호를 무한(0) 반복으로 startTime + 1초에 재생을
  % 시작합니다:
  PsychPortAudio('Start', pafixedsine, 0, startTime + 1);

  % freq Hz 위상 이동 가능한 코사인 톤을 무한 지속(1)으로 재생할 슬레이브
  % 장치를 만듭니다. 실제 사운드카드의 오디오 채널 2로 출력합니다. 이를
  % 위해 pashiftsine 슬레이브 장치에 두 개(2)의 사운드 채널을 두고, 둘 다
  % 자기 사운드를 pamaster의 2번째 채널로 믹스해 넣도록 합니다([2, 2]):
  pashiftsine = PsychPortAudio('OpenSlave', pamaster, 1, 2, [2, 2]);

  % 믹스용 pashiftsine의 첫 번째 채널에는 cos() 파, 두 번째 채널에는
  % 90도 위상 이동된 sin() 파를 넣습니다. 두 파는 함께 믹싱되어 2번째
  % 마스터 채널로 출력되지만 진폭/볼륨은 서로 다릅니다. 90도 위상 차이가
  % 나는 두 파의 가중합은 두 파의 상대 진폭에 따라 위상이 이동된 'freq' Hz
  % (코)사인 파를 만듭니다. 그 뒤의 수학은 하위 함수 updatePhase()를
  % 참고하세요:
  srcmixtones = [cos(support) ; sin(support)];
  PsychPortAudio('FillBuffer', pashiftsine, srcmixtones);

  % updatePhase()는 두 파의 적절한 상대 볼륨/진폭을 계산해 pashiftsine 가상
  % 오디오 장치의 채널 볼륨으로 지정하므로, 믹싱 결과 'freq' Hz의 위상 이동된
  % ('phase') 코사인 파가 됩니다:
  updatePhase(phase, pashiftsine);

  % 피크 볼륨 50% 즉 0.5로 startTime + 1초에 사운드 파의 무한 재생을
  % 시작합니다:
  PsychPortAudio('Volume', pashiftsine, 0.5);
  PsychPortAudio('Start', pashiftsine, 0, startTime + 1);

  % 키보드 확인과 위상 조절을 위한 루프:
  while 1
    [down, ~, keys] = KbCheck(-1);
    if down
      if keys(ESCAPE)
        break;
      end

      if keys(rightArrow)
        % 위상 이동을 1도 증가:
        phase = mod(phase + 1, 360);
        updatePhase(phase, pashiftsine);
      end

      if keys(leftArrow)
        % 위상 이동을 1도 감소:
        phase = mod(phase - 1, 360);
        updatePhase(phase, pashiftsine);
      end
    end

    if showit
      % 정확히 0.1초 분량의 캡처된 사운드를 가져옵니다:
      recorded = PsychPortAudio('GetAudioData', paoutputcapture, [], 0.1, 0.1);

      % 두 오디오 트랙을 창에 그립니다:
      xpos = 1:size(recorded, 2);
      xpos = [xpos xpos(end:-1:1)];
      recorded = [recorded(:, 1:end) recorded(:, end:-1:1)];
      Screen('FramePoly', win, [1 0 0], [xpos' , [100 + recorded(1,:) * 100]']);
      Screen('FramePoly', win, [0 1 0], [xpos' , [100 + recorded(2,:) * 100]']);

      % 표시합니다. 자극 시작에 동기화하지 않으므로 디스플레이 리프레시
      % 레이트까지 느려지지 않습니다.
      Screen('Flip', win, [], [], 1);
    else
      % 위상이 너무 빨리 바뀌지 않도록 잠깐 쉽니다. 50 msec면 충분합니다:
      WaitSecs('YieldSecs', 0.050);
    end
  end

  % 오디오 관련된 모든 것을 멈추고 닫습니다:
  PsychPortAudio('Close');
  if showit
    % 창을 닫습니다:
    sca;
  end

  % 선택적 플로팅 코드:
  % close all;
  % plot(1:length(recorded), recorded(1,:), 'r', 1:length(recorded), recorded(2,:), 'b');

  % 끝, 안녕.
end

function updatePhase(phase, pahandle)
  % 위상(도)을 라디안으로 변환합니다:
  shift = phase * pi / 180;

  % 진폭 1.0이고 'phase'도(즉 shift 라디안)만큼 이동된 결과 파를 위해 두 파의
  % 상대 진폭/볼륨을 계산합니다:
  %
  % https://cpb-us-e1.wpmucdn.com/cobblearning.net/dist/d/1007/files/2013/03/Linear-Combinations-and-Sum-Difference-1xsp3e8.pdf
  % 에서 다음 요령을 배웁니다:
  %
  % a1과 a2가 주어졌을 때, 같은 주파수 x = 2*pi*freq*t의 사인 파와 코사인
  % 파의 가중합에 대해 다음 등가 관계가 성립합니다:
  %
  % a1 * cos(x) + a2 * sin(x) = A * cos(x - shift), 여기서
  % A = sqrt(a1^2 + a2^2); 그리고 shift = arctan(a2 / a1)
  %
  % 따라서 원하는 'shift'에 대해
  % a2 / a1 = tan(shift)이고, tan(shift) = sin(shift) / cos(shift)임을
  % 알고 있으므로:
  %
  % 따라서:
  %
  % a2 = sin(shift), a1 = cos(shift), 그리고
  % A = sqrt(sin(shift)^2 + cos(shift)^2) = sqrt(1) = 1, 즉 A = 1.
  %
  a1 = cos(shift);
  a2 = sin(shift);

  % 새 볼륨/진폭을 원자적으로 지정합니다. pahandle의 채널 1에는 cos(x) 파가,
  % 채널 2에는 sin(x) 파가 들어 있으므로 PsychPortAudio의 믹싱은 가중합
  % a1 * cos(x) + a2 * sin(x)를 만들며, 이는 cos(x - shift)의 오디오 신호,
  % 즉 'shift'만큼 위상 이동된 코사인 파와 같습니다:
  PsychPortAudio('Volume', pahandle, [], [a1, a2]);
  fprintf('New phase: %f degrees.\n', phase);
end
