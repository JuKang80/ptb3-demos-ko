% LinuxGameMode - "gamemode"를 통해 Linux 성능 최적화를 설정하는 방법
%
% Linux 시스템에서 그래픽 및 연산 성능을 높이고 까다로운 실험 패러다임의 실시간 동작을 더욱 개선하기 위해 몇 가지 추가 성능 최적화를
% 활성화하려는 경우, Priority()가 여기로 오라고 안내했기 때문에 이 페이지에 오셨을 것입니다.
%
% "gamemode" 패키지는 게임 회사 "Feral Interactive"가 개발한 선택적 Linux 패키지입니다. 까다로운 비디오 게임에서
% 높은 성능을 내도록 Linux 시스템을 자동으로 최적화하기 위한 것입니다. 다행히도 고사양 비디오 게임에 도움이 되는 동일한 최적화가
% 까다로운 심리물리학 패러다임의 성능에도 도움이 될 수 있으며, 특히 저지연 사운드 및 하드웨어 입출력과 고성능 그래픽 및 시각 자극에
% 유용합니다.
%
% 스크립트가 우선순위 수준 n > 0(즉, 실시간 우선순위)으로 Priority(n) 명령을 실행하면, Psychtoolbox는
% gamemode 패키지가 Linux 시스템에 설치되어 올바르게 설정되어 있는지 확인합니다. 설치되어 있으면 gamemode 패키지에
% Linux 시스템을 "Game mode"로 전환하도록 요청하며, 이는 Priority(0)가 실행되거나 clear Screen, clear
% mex, 또는 clear all이 실행되거나 Octave/Matlab이 종료될 때까지 유지됩니다.
%
% gamemode로 전환하면 성능을 저하시킬 수 있는 화면 보호기, 화면 잠금 장치 및 다양한 절전 기능이 비활성화됩니다. 처리 지연 시간을
% 최소화하고 최대 속도를 내기 위해 CPU를 고성능·고전력 소비 모드로 전환합니다(CPU governor를 "performance" 모드로
% 전환). 또한 디스크 액세스나 기타 하드웨어 액세스 등 모든 입출력에 Psychtoolbox에 추가 우선순위를 부여합니다. 선택적으로, 설정
% 파일에 지정한 경우 Psychtoolbox 최적화 위에 추가 실시간 스케줄링 최적화를 활성화하며, 선택적으로 지원되는 그래픽 카드를 고성능
% 모드로 조정합니다. 예를 들어 독점 드라이버를 사용하는 최신 NVidia GPU와 amdgpu 또는 amdgpu-pro 오픈 소스 또는
% 하이브리드 드라이버를 사용하는 모든 최신 AMD GPU가 해당됩니다.
%
% "gamemode" 패키지는 기본적으로 설치되지 않지만, 일부 Ubuntu Linux 배포판용 최신 버전을 다음 출처에서 구할 수 있습니다.
%
% Ubuntu 20.04 LTS 이상, 그리고 Debian 10 "Buster" 이상에서는 gamemode가 배포판에 포함되어 있습니다.
% NeuroDebian이나 사용 중인 배포판을 통해 Psychtoolbox를 설치하면 자동으로 설치되며, 터미널 창에서 간단한 명령으로 설치할
% 수도 있습니다: sudo apt install gamemode
%
% gamemode 패키지 소스 코드의 최신 버전을 직접 다운로드하여 업스트림 소스에서 직접 컴파일하고 설치할 수도 있습니다:
%
% https://github.com/FeralInteractive/gamemode
%
% 그곳에서 패키지의 확장 설정에 관한 문서도 찾을 수 있습니다. 예를 들어 GPU 성능을 추가로 조정하기 위한 .ini 설정 파일 예제가
% 있습니다:
%
% https://github.com/FeralInteractive/gamemode/blob/master/example/gamemode.ini
%
% PsychLinuxConfiguration을 실행하면 Psychtoolbox와 함께 고성능으로 사용하도록 이미 최적화된
% gamemode.ini 파일을 시스템에 설치할 것을 제안합니다.
%
% 멀티-GPU 시스템, 예를 들어 하이브리드 그래픽 노트북 사용자는 설치 후 /etc/gamemode.ini 파일을 수동으로 편집해야 할 수
% 있습니다. 설정 파일에 최적화할 그래픽 카드의 카드 번호가 지정되어 있기 때문입니다. 듀얼-GPU 시스템에서는 기본 카드 번호 0이 잘못된
% 것일 수 있으며, 사용자가 수동으로 1로 변경해야 합니다.
%
% 또한 gamemode.ini 파일의 기본 설정은 CPU와 GPU가 열 및 전력 예산을 공유하기 때문에 일부 Intel 통합 GPU에서는
% 최적이 아닐 수 있습니다. 이 문제에 대한 자세한 논의는
% https://github.com/FeralInteractive/gamemode/pull/179을 참고하세요.
% igpu_power_threshold=0.3
% 라는 조정 가능한 매개변수가 있으며, 0.0에서 1.0 사이의 값으로 사용자의 기기와 작업 부하에 맞게 조정할 수 있습니다.
% 다만 0.3이 합리적인 기본값일 것입니다. 자세한 설명은 .ini 파일을 참고하세요.
