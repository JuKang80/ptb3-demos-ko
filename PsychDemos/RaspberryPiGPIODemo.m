function RaspberryPiGPIODemo
% RaspberryPiGPIODemo - RaspberryPi에서 GPIO의 기본적인 사용법을 보여줍니다.
%
% Pi GPIO에 대한 전체 접근 권한을 사용하는 데모입니다.
%
% 비-root 사용자로 GPIO에 접근하려면 사용자 계정이 Unix 그룹 'gpio'에
% 속해 있어야 합니다. PsychLinuxConfiguration에서 해당 설정을 맡기면
% 계정을 자동으로 추가해 줍니다. 'gpio' 명령줄 유틸리티는 비-root
% 권한으로는 코드에서 제어할 수 없는 GPIO 측면을 설정하는 데 사용할 수
% 있습니다. 따라서 이 스크립트에는 그 보조 유틸리티를 호출하는 여러
% system() 호출이 등장합니다. RPiGPIOMex mex 파일이 동작하지 않는다면
% 필요한 libwiringPi 런타임 라이브러리를 제공하는 'wiringPi' 패키지를
% 설치해야 합니다. RaspberryPi OS 11 이후 버전에서는 wiringPi가 더 이상
% 존재하지 않지만, 아래 링크에서 대체 Debian(armhf) 패키지를 찾을 수
% 있을 것입니다:
%
% https://github.com/WiringPi/WiringPi/releases
%
% 이 데모는 RPi 2B의 LED 두 개(빨간색 전원 LED와 초록색 상태 LED)를
% 깜빡이거나 번갈아 켜서 디지털 입출력(digital i/o)을 보여줍니다.
%
% 커넥터에 있는 실제 GPIO 핀인 Broadcom 핀 17에서 상승 에지(rising edge)
% 트리거를 효율적으로 기다리는 방법을 보여줍니다. 커넥터에 스위치를 실제로
% 연결할 필요가 없도록, 내부의 프로그래밍 가능한 풀업(pullup) 및
% 풀다운(pulldown) 저항을 사용해 핀에 외부 트리거 입력이 들어오는 상황을
% 흉내 냅니다.
%
% RPiGPIOMex 파일은 PTB에 범용 I/O 드라이버가 생길 때까지 작업을
% 시작하기 위한 임시 방편에 불과하다는 점에 유의하세요. RPiGPIOMex의
% 개발과 지원은 앞으로 중단될 수 있으며, 배포판에서 아예 제거될 수도
% 있습니다! 미리 대비해 두세요. 예를 들어, 나중에 더 나은 I/O 드라이버로
% 전환하기 쉽도록 M-File 래퍼(wrapper)로 감싸 두는 방법이 있습니다.
%
% RPiGPIOMex에 사용하는 모든 핀 번호는 커넥터의 핀 번호나 wiringPi의 핀
% 번호가 아니라 Broadcom GPIO 핀 번호입니다!
%
% 커넥터 핀과 Broadcom GPIO 핀 사이의 편리한 변환 표는 아래 웹사이트에서
% 볼 수 있습니다: https://pinout.xyz
% 터미널에서 'pinout' 명령을 실행해도 핀 매핑을 출력할 수 있습니다.
%

% History:
% 26-Jun-2016 mk  Written.
% 22-Jul-2016 mk  Clarify pin numbering more, reference https://pinout.xyz
% 18-Aug-2023 mk  Update for current libwiringPi, remove now defunct demo code.

if ~IsARM || ~exist('RPiGPIOMex', 'file')
  fprintf('This demo only works on the RaspberryPi. Bye.\n');
  return;
end

% Pi 리비전(revision)을 가져옵니다. 현재는 1보다 큰 리비전만 처리합니다:
revision = RPiGPIOMex

if revision < 2
  error('Sorry, RaspberryPi models before revision 2 are not yet supported. ');
end

% RPi 2B(그리고 이후 모델도?)의 LED에 연결된 Broadcom GPIO 핀 번호입니다.
% 1세대 모델은 핀 번호가 달랐기 때문에 위에서 2세대 이상인지 확인했습니다:
redled = 35;
greenled = 47;

% OS와 LED를 분리해 우리만 LED를 제어할 수 있게 합니다:
% 커넥터의 실제 GPIO 핀에는 필요 없는 작업입니다...
fprintf('Please enter your sudo password if prompted, to allow LED control on RPi.\n');
system('sudo -S /bin/bash -c ''echo none > /sys/class/leds/led0/trigger''');
system('sudo -S /bin/bash -c ''echo none > /sys/class/leds/led1/trigger''');

% 비-root 애플리케이션에 사용하도록 export된 모든 핀과
% 해당 설정을 나열합니다:
system('gpio exports')

% 핀을 출력 모드로 전환합니다:
RPiGPIOMex(3, redled, 1);
RPiGPIOMex(3, greenled, 1);

% 마지막에 복원하기 위해 현재 LED 상태를 기억해 둡니다:
oldRed = RPiGPIOMex(0, redled)
oldGreen = RPiGPIOMex(0, greenled)

% 10초 동안 빨간색 LED와 초록색 LED를 번갈아 켭니다:
timeout = GetSecs + 10;
while GetSecs < timeout
  RPiGPIOMex(1, redled, 1);
  RPiGPIOMex(1, greenled, 0);
  WaitSecs(0.5);
  RPiGPIOMex(1, redled, 0);
  RPiGPIOMex(1, greenled, 1);
  WaitSecs(0.5);
end

% 원래 LED 상태로 복원합니다:
RPiGPIOMex(1, redled, oldRed);
RPiGPIOMex(1, greenled, oldGreen);

% 디스크 활동, 전원 공급 상태, 시스템 상태를 표시하도록
% OS가 LED를 다시 제어하게 합니다:
system('sudo -S /bin/bash -c ''echo mmc0 > /sys/class/leds/led0/trigger''');
system('sudo -S /bin/bash -c ''echo input > /sys/class/leds/led1/trigger''');

% 입력 핀에서 트리거 신호가 들어오기를 효율적으로 기다리는 기능을
% 시험합니다.

% 17번 핀을 입력 모드로 전환합니다:
RPiGPIOMex(3, 17, 0);

% 핀을 LOW로 당깁니다:
RPiGPIOMex(4, 17, -1);
statelow = RPiGPIOMex(0, 17)

% 외부 상승 에지 트리거를 흉내 내기 위해 핀을 HIGH로 당깁니다:
RPiGPIOMex(4, 17, +1);
statehi = RPiGPIOMex(0, 17)

% 다시 LOW로 당깁니다:
RPiGPIOMex(4, 17, -1);
statelow = RPiGPIOMex(0, 17)

% 최대 10초까지 상승 에지 트리거를 기다리는 작업을
% 연속으로 세 번 수행합니다:
trigger1 = RPiGPIOMex(5, 17, 10000)
trigger2 = RPiGPIOMex(5, 17, 10000)
trigger3 = RPiGPIOMex(5, 17, 10000)

% 트리거 이후에는 HIGH 상태여야 합니다:
posthi = RPiGPIOMex(0, 17)

% 핀을 트라이스테이트(tristate)로 설정합니다:
RPiGPIOMex(4, 17, 0);
statetri = RPiGPIOMex(0, 17)

return;
