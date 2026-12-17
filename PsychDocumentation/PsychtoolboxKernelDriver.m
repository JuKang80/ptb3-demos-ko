% PsychtoolboxKernelDriver - Apple OS-X용 저수준 지원 드라이버
%
% PsychtoolboxKernelDriver (PKD)는 MacOS-X 커널 확장 기능(kext)입니다. 현재 X1000 시리즈의
% AMD/ATI Radeon 그래픽 카드와 HD2000 시리즈부터 AMD RX 400 "Polaris" 그래픽 카드까지 어느 정도 작동할
% 것으로 예상됩니다. 최근의 일부 Polaris GPU와 모든 Vega GPU 및 이후 모델은 현재 지원되지 않습니다.
%
% NVidia 카드에서는 고정밀 타임스탬프를 위한 빔포지션 쿼리만 지원됩니다. Intel 그래픽 칩은 대부분 지원되지 않습니다.
%
% 이 드라이버는 관리자 권한을 가진 사용자가 수동으로 설치해야 하며, PTB-3에 몇 가지 특별한 서비스를 제공합니다. 즉, 시작 시 이러한
% 드라이버를 감지하면 PTB의 기능이 확장/향상됩니다.
%
% * 빔포지션 쿼리(help BeampositionQueries 참조)는 특히 견고하고 정확한 자극 제시 타임스탬프를 가능하게 합니다.
%   빔포지션 쿼리는 OS-X 10.9 및 이후 버전에서는 더 이상 지원되지 않으며, AMD/ATI 또는 Intel 그래픽을 사용하는
%   Intel 기반 Macintosh 컴퓨터에서는 전혀 지원되지 않았습니다. 이 드라이버는 NVidia 및 AMD/ATI GPU에서 이
%   기능을 복원합니다. Intel GPU에 대한 지원은 기본적으로 비활성화되어 있습니다. 이는 Intel 그래픽 하드웨어의 수정할 수 없는
%   비호환성으로 인해 시스템 충돌을 일으킬 수 있으며, 이는 전적으로 저희 통제를 벗어난 문제이기 때문입니다.
%
% * 멀티헤드 디스플레이 동기화: 이 드라이버는 멀티헤드 그래픽 카드에 연결된 디스플레이의 새로 고침 주기를 동기화하여 피험자에게 고품질의
%   티어링 없는 양안 및 스테레오 자극을 제공할 수 있게 합니다. 이 기능은 AMD/ATI 그래픽 카드에서만 지원됩니다.
%
% * 색상 구성요소당 10비트 프레임버퍼 사용: 이 드라이버는 카드에서 색 채널당 2비트의 추가 색 출력 정밀도를 활성화하여, 드라이버 없이
%   사용할 수 있는 16.8백만 가지 색상 대신 10억 가지의 다양한 색조를 가능하게 합니다. 이 기능은 AMD/ATI 그래픽 카드에서만
%   지원되었으며, Apple이 OSX 10.11 및 이후 버전에서 이 기능을 제공할 수 있는 능력을 방해한 이후 Psychtoolbox
%   3.0.14부터는 더 이상 지원되지 않습니다.
%
% * 이 드라이버는 CRS Bits+ 또는 Bits# 박스, VPixx Inc.의 DataPixx 및 ViewPixx 기기, 그리고 이와
%   유사한 장비처럼 높은 색상/휘도 정밀도의 디스플레이 장치와 함께 그래픽 카드를 사용할 때 그래픽 드라이버와 운영체제의 버그로 인해
%   발생하는 몇 가지 문제를 해결하기 위한 우회 방식을 구현합니다. 이는 AMD/ATI 그래픽 하드웨어에서만 지원되며, 최신 AMD GPU
%   또는 macOS 버전에서는 더 이상 작동하지 않을 수 있습니다(확인되지 않음).
%
% 이 드라이버는 한 번에 하나의 그래픽 카드에서만 작동합니다. GPU가 하나인 시스템에서는 문제없이 작동합니다. 통합 Intel GPU와 개별
% NVidia 또는 AMD GPU가 있는 MacBookPro 하이브리드 그래픽 시스템에서는 적절한 GPU로 자동으로 전환하여 사용합니다. 여러
% 개의 개별 GPU가 설치된 멀티 GPU 시스템, 예를 들어 여러 장의 그래픽 카드가 설치된 MacPro에서는 기본적으로 GPU 0을
% 사용합니다. 명령 PsychTweak('UseGPUIndex', gpuidx)를 호출하여 다른 GPU를 사용하도록 지정할 수 있습니다.
% GPU 'gpuidx'를 선택하려면(번호는 0에서 시작) clear Screen을 호출하여 Screen()이 실제로 새 설정을 반영하도록
% 합니다. 현재 여러 GPU의 동시 사용은 지원되지 않습니다.
%
% 이 드라이버는 전체 운영체제와 그래픽 하위 시스템 및 드라이버를 우회하여 하드웨어에 매우 낮은 수준으로 접근하기 때문에 문제가 발생할
% 가능성이 약간 있습니다. 10년 넘게 테스트해 온 동안 그러한 문제는 나타나지 않았지만, 향후 일부 OSX 시스템에서는 발생할 수 있습니다.
% 그래서 이 드라이버는 영구적인 실험적 기능으로 간주됩니다.
%
% 설치 방법(1회 설정) - OSX 10.11 "El Capitan" 이상에서만:
% ---------------------------------------------------------------------------
%
% 다음 예시와 같이 PsychtoolboxKernelDriver64Bit.kext.zip을 설치합니다.
%
% 터미널에 다음을 입력해야 합니다:
%
% cd /Library/Extensions/
% sudo unzip /PathToPsychtoolbox/Psychtoolbox/PsychHardware/PsychtoolboxKernelDriver64Bit.kext.zip
%
% "PathToPsychtoolbox"는 Psychtoolbox 폴더의 경로로 바꿔야 합니다. 예를 들어 Psychtoolbox가
% /Users/kleinerm/Psychtoolbox 아래에 설치되어 있다면 위 명령은 다음과 같습니다:
%
% sudo unzip /Users/kleinerm/Psychtoolbox/PsychHardware/PsychtoolboxKernelDriver64Bit.kext.zip
%
%
% 이 명령은 몇 초 후에 드라이버를 자동으로 로드하며, 시스템을 재시작할 때마다도 자동으로 로드합니다.
%
% 드라이버 로드에 실패하면 Psychtoolbox 포럼에 보고해 주세요. 유효하지 않은 암호화 서명 때문에 로드에 실패하는 경우, 임시
% 방편으로 "System integrity protection"(SIP)를 비활성화할 수 있습니다. 그 방법은 인터넷에서 찾을 수 있습니다.
% 이렇게 하면 커널 드라이버가 로드되지만, 잠재적인 해커·바이러스·트로이 목마 공격 및 기타 보안 위협에 대한 시스템의 저항력이 떨어집니다.
%
% OSX 10.13 "High Sierra" 이상을 사용 중이라면, iToys 회사는 macOS의 온갖 불편함에 더해 추가적인 장애물을 세워
% 두었습니다. "kextload"에서 "System policy prevents loading the kernel extension." 오류
% 메시지가 나오거나 다른 이유로 실패한다면 다음 지침을 읽어 보세요:
%
% https://developer.apple.com/library/content/technotes/tn2459/_index.html
%
% macOS 10.14 "Mojave"를 사용 중이라면, SIP를 비활성화하지 않는 한 드라이버가 전혀 로드되지 않을 수 있습니다. Apple
% 때문에 Apple이 우리 앞에 추가적인 장애물을 세워 두었습니다!
%
% 최신이면서 가장 값비싼 Apple 컴퓨터 중 일부와 "AMD Radeon Pro" 500 시리즈 RX GPU의 일부 모델을 사용하는데
% Psychtoolbox가 그래픽 카드를 인식하지 못한다면, 대신 이 업데이트된 드라이버를 설치해야 할 수 있습니다:
%
% /PathToPsychtoolbox/Psychtoolbox/PsychHardware/PsychtoolboxKernelDriverUpTodDate_Unsigned.kext.zip
%
% 이 드라이버는 아직 암호화 서명이나 우리의 증명이 없으므로, macOS가 추가적인 장애물을 놓을 수 있습니다. 예를 들어 시스템 부팅 시
% 드라이버를 자동으로 로드하지 않고, 터미널 창에서 kextload 또는 kexttool 명령으로 수동으로 로드해야 할 수 있습니다. SIP를
% 비활성화하고, 그 외에는 행운을 빕니다!
%
% Apple의 최신 "걸작"에 있는 또 다른 제약은 다중 디스플레이 설정에서 화면-비디오 출력 매핑의 자동 감지가 안정적으로 작동하지 않을 수
% 있다는 점입니다. 이 문제의 우회 방법은 "help DisplayOutputMappings"에서 확인하세요.
%
% Psychtoolbox의 새 버전과 함께 제공되는 더 최신 버전으로 업그레이드하는 방법:
% --------------------------------------------------------------------------------------
%
% 드라이버 업그레이드 전에 다음과 같이 드라이버를 언로드하고 삭제할 수 있습니다:
%
% sudo kextunload /Library/Extensions/PsychtoolboxKernelDriver.kext
% sudo rm -R /Library/Extensions/PsychtoolboxKernelDriver.kext
%
% 구형 설정에서는 드라이버가 /System/Library/Extensions/에 있을 수 있으므로, 위 방법이 작동하지 않으면 그곳에서
% 삭제하세요:
%
% sudo kextunload /System/Library/Extensions/PsychtoolboxKernelDriver.kext
% sudo rm -R /System/Library/Extensions/PsychtoolboxKernelDriver.kext
%
% 그런 다음 위의 설치 지침을 따르면 됩니다.
%
% 모든 것이 잘 진행되면, Psychtoolbox는 Screen() mex 파일이 처음 로드되어 사용될 때 드라이버의 사용 가능 여부(및
% 사용)를 보고합니다. 즉시 나타나지 않으면, "clear Screen"을 입력하여 Screen을 강제로 다시 로드하세요.
%
