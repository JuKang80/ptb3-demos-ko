function VideoDelayLoopMiniDemo(delayframes, duration, roi, firewireBasler)
% VideoDelayLoopMiniDemo([delayframes = 0][, duration = 30][, roi][, firewireBasler = 0]);
%
% 카메라와 디스플레이 조합으로 지연된 시각 피드백을 구현하는
% PsychVideoDelayLoop() 함수의 가장 단순한 사용법을 보여줍니다.
%
% 'delayframes' == 캡처된 프레임 단위로 요청하는 지연: 0 = 최소 지연
% (즉, 지연 0을 요청하고 카메라 + 디스플레이 조합이 낼 수 있는 최소값을
% 그대로 받습니다).
%
% 데모는 보정을 위해 시작 시간이 조금 걸린 뒤 30초 동안 시각 피드백을
% 제공하고 끝납니다. 초 단위로 다른 'duration'을 지정하면 그만큼 실행합니다.
%
% 'firewireBasler'의 기본값은 0입니다. 1로 설정하면 IIDC-1394 규격
% Firewire 카메라인 Basler A602f에 맞게 설정을 바꿉니다.
%
% 내장 iSight 카메라가 있는 MacOS/X Intel MacBookPro에서 테스트했습니다.
% 다만 이 루틴은 원래 GNU/Linux용으로 개발·테스트·최적화되었기 때문에
% 다른 운영체제에서는 기능, 유연성, 성능이 제한적입니다. Apple 내장
% iSight 같은 USB 카메라는 고유 지연이 꽤 커서 저지연 피드백에
% 진지하게 쓰기에는 적합하지 않습니다. 낮은 지연이 필요하면 좋은 IIDC
% Firewire 카메라를 고르십시오. 정말 낮은 지연과 최적의 제어를 원하면
% Linux를 사용하십시오.
%
% 이 데모는 개념 증명(proof of concept)일 뿐입니다. 주의해서 사용하십시오!

% History:
% 06/09/2007 Written (MK)
% 02/16/2010 Bugfixes and improvements. (MK)

global log

% 설치 상태 확인:
AssertOpenGL;

KbName('UnifyKeyNames');

if nargin < 1 || isempty(delayframes)
    delayframes = 0; % 기본값으로 지연 0(==최소 지연)을 선택합니다.
end

if nargin < 2 || isempty(duration)
    duration = 30;
end

if nargin < 3 || isempty(roi)
    roi = [];
end

if nargin < 4 || isempty(firewireBasler)
    % 기본값은 평범한 비 IIDC-1394 카메라입니다:
    firewireBasler = 0;
end

if firewireBasler
    % Basler 카메라와 다른 Firewire 카메라는 OS/X에서 Apple 엔진 대신
    % libDC1394 캡처 엔진을 사용합니다. DC1394가 훨씬 좋은 결과를
    % 냅니다:
    oldEngine = Screen('Preference','DefaultVideoCaptureEngine', 1);
end

% 화면에 onscreen window를 엽니다:
screenid = max(Screen('Screens'));
w=Screen('OpenWindow', screenid);

PsychVideoDelayLoop('Verbosity', 10);

% 지연된 시각 피드백을 위한 비디오 캡처 엔진을 엽니다. 이 설정은
% Apple 내장 iSight에 맞춰져 있으므로 다른 카메라에서는 조정이 필요할
% 수 있습니다:
% A602 Basler 카메라는 grayscale만 가능하므로 Basler 카메라라면
% color 플래그를 0으로 설정합니다:
PsychVideoDelayLoop('Open', w , [], roi, 1 - firewireBasler);

% 목표 프레임레이트 30 Hz에 맞춰 디스플레이와 카메라를 조정·보정해
% 봅니다. 이 기능은 Linux에서만 완전히 동작합니다. OS/X나 Windows에서는
% 내부 타이밍만 보정하고 디스플레이 refresh 간격은 조정하지 못하는데,
% 이 운영체제들이 그런 조정을 지원하지 않기 때문입니다:
if firewireBasler
    % Basler 카메라 A602는 60 fps를 낼 수 있습니다:
    PsychVideoDelayLoop('TuneVideoRefresh', 60);

    % OS/X에서는 최소한 'TuneVideoRefresh' 뒤에 카메라를 닫았다 다시 열어야
    % 합니다. 일부 OS/X 버전의 Firewire 스택 버그 때문인데, 적어도
    % Leopard에 문제가 있는 것으로 알려져 있습니다:
    PsychVideoDelayLoop('Close');
    PsychVideoDelayLoop('Open', w , [], roi, 1 - firewireBasler);
else
    % 평범한 카메라: 카메라를 다시 열 필요가 없다고 보고 30 fps
    % 캡처 속도만 사용합니다:
    PsychVideoDelayLoop('TuneVideoRefresh', 30);
end

% 'duration'초의 timeout을 설정합니다. 피드백 루프는 최대 그 시간만큼만
% 실행됩니다:
PsychVideoDelayLoop('SetAbortTimeout', duration);

% 'duration'초보다 일찍 끝내기 위해 ESCape 키를 중단 키로 설정합니다:
PsychVideoDelayLoop('SetAbortKeys', KbName('ESCAPE'));

% 전체 화면으로 좌우 반전(mirrored) 표시를 수행합니다:
PsychVideoDelayLoop('SetPresentation', 1, 1, 0);

% 최대 'duration'초 동안 timestamp 로깅을 켭니다:
PsychVideoDelayLoop('SetLogging', 1, duration);

% 'delayframes' 프레임의 지연으로 지연 루프를 실행하고, A602 카메라
% 온라인 키보드 제어를 허용합니다:
PsychVideoDelayLoop('RunLoop', delayframes, firewireBasler);

% 끝났습니다. 타이밍 로그를 'log'로 가져옵니다:
log = PsychVideoDelayLoop('GetLog');

% 끝났습니다. 비디오 캡처 엔진과 지연 루프를 닫습니다:
PsychVideoDelayLoop('Close');

% onscreen window를 닫고 모든 다른 리소스를 해제합니다:
sca;

if firewireBasler
    % 캡처 엔진 설정을 복원합니다:
    Screen('Preference','DefaultVideoCaptureEngine', oldEngine);
end

% 캡처/표시된 각 프레임의 전체 지연 그래프를 그립니다:
close all;
plot(log(3,:) * 1000);

% 잘 끝났습니다.
return;
