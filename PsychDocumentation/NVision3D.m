% NVision3D - NVidia NVision 스테레오 안경 지원.
%
% Psychtoolbox는 NVidia의 NVision 스테레오 키트에 포함된 USB 구동 스테레오 셔터 안경 사용을 지원합니다. USB
% 지원은 현재 64비트 Linux 시스템, 즉 Linux의 64비트 Octave 및 64비트 Matlab으로 제한됩니다.
%
% 3-Pin-Mini-DIN 스테레오 출력 커넥터가 있는 적합한 NVidia Quadro 시리즈 GPU 또는 AMD Fire 시리즈 GPU를
% 통해 이러한 셔터 안경을 구동하려면 스테레오 이미터를 해당 커넥터에 연결하고, 그래픽 카드를 설정한 다음, Psychtoolbox에서
% stereomode 1을 선택하면 됩니다.
%
% USB 커넥터를 통해 모든 벤더의 그래픽 카드로 이러한 셔터 안경을 구동하려면 스크립트에서 stereomode 11을 선택하고 사전에 다음
% 설정 단계를 수행해야 합니다. 이 기능은 현재 64비트 Linux에서만 지원되며, 매우 실험적인 성격으로서 안정적으로 작동하거나 아예
% 작동한다는 보장은 전혀 없습니다.
%
% USB 구동 스테레오 안경은 <http://sourceforge.net/projects/libnvstusb>에서 제공하는 LGPL 라이선스 오픈 소스
% 라이브러리 nvstusb를 사용하여 활성화됩니다. 감사합니다! 라이브러리 소스 코드 사본은
% PsychSourceGL/Cohorts/libnvstusb-code-32/ 하위 폴더에서 찾을 수 있으며, 원본 코드는 해당 폴더의
% libnvstusb-code-32.zip 파일에 있습니다. Psychtoolbox 소스 코드가 포함된 PsychSourceGL 폴더를 얻는
% 방법은 "help UseTheSource"를 참조하세요.
%
%
% 설정 단계:
%
% 1. Linux 배포판의 패키지 관리자 또는 NeuroDebian에서 PTB를 설치한 경우 PsychLinuxConfiguration을
%    실행하세요. DownloadPsychtoolbox 또는 UpdatePsychtoolbox를 통해 설치했다면
%    PsychLinuxConfiguration이 이미 실행되었을 것입니다. 함수가 udev 규칙 파일을 업데이트할지 승인을 요청할 때
%    반드시 "yes"로 답하세요.
%
% 2. 컴퓨터를 재부팅하세요.
%
% 3. 스테레오 이미터를 적합한 USB 포트에 연결하세요.
%
% 4. 어디선가 nvstusb.fw 파일을 구하세요. Google 검색으로 인터넷에서 찾을 수도 있고, 터미널 창에서
%    Psychtoolbox/PsychHardware 폴더에 있는 nvstusb-extractfw 도구를 사용할 수도 있습니다. 이 도구는
%    Microsoft Windows용으로 설치된 NVidia 스테레오 드라이버 파일을 가리켜야 하므로, 당연히 NVidia 카드가 장착된
%    작동하는 MS-Windows 설치가 필요합니다. 아니면 이 웹사이트의 nvstusb.fw 생성 지침을 따르세요:
%    <http://nvstusb.gnu-log.net/>
%
% 5. nvstusb.fw 파일을 홈 디렉터리에 복사하세요. 예를 들어 사용자 이름이 mathilde라면
%    /home/mathilde/nvstusb.fw에 복사하고, 더 좋은 방법은 Psychtoolbox 설정 디렉터리에 복사하는 것입니다.
%    예: /home/mathilde/.Psychtoolbox/nvstusb.fw
%
% 6. 이제 설정이 완료되었습니다. 예를 들어 StereoDemo(11) 또는 ImagingStereoDemo(11)을 실행하세요.
%
