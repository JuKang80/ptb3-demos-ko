% InstallKinect - Kinect 드라이버 설치 지침.
%
% MS-Windows:
% -----------
%
% Windows의 Psychtoolbox는 현재 원래의 XBOX-360 Kinect만 지원하며, "Kinect for Windows"의 최신
% 버전은 지원하지 않습니다. 최신 버전을 사용하려면 GNU/Linux를 사용하세요.
%
% 1. Psychtoolbox/PsychContributed/Kinect-v16-WindowsDrivers.zip 파일의 압축을 임시
%    폴더(예: C:\tmp\KinectDrivers)에 풀어 주세요.
%
% 2. 인터페이스 케이블을 사용해 Kinect 박스를 USB 포트에 연결하세요.
%
% 3. Windows 하드웨어 설치 도우미가 시작되어 새로 감지된 하드웨어를 알려 주고 드라이버를 요청합니다. "자동으로 드라이버 검색"
%    옵션에는 "아니요"를 선택하고, "직접 드라이버 제공"을 선택하세요. 다음 탭에서 "드라이버 찾아보기"를 선택한 뒤, 1단계에서 압축을
%    푼 임시 폴더를 드라이버 폴더로 지정하세요. 확인을 누르세요.
%
% 4. 드라이버가 zip 파일에서 설치되고, 장치 관리자가 새 장치를 알린 다음 다른 장치의 설치를 요청합니다. 더 이상 설치할 장치가 없을
%    때까지 3단계의 절차를 반복하세요. Kinect는 비디오 카메라, 오디오 사운드카드, Kinect 모터 등 여러 개의 별도 장치로
%    나타나므로, 모든 드라이버가 설치될 때까지 이 절차가 세 번에서 네 번 반복됩니다.
%
% 5. 설치 도우미가 새 장치가 완전히 작동한다고 알려 줍니다. 도우미를 종료하세요.
%
% 6. Kinect를 뽑았다가 몇 초 기다린 후 다시 연결해 올바르게 감지되는지 확인하세요.
%
% 7. 이제 Matlab 또는 Octave를 시작하고 Kinect를 사용할 수 있습니다! 먼저 KinectDemo와 Kinect3DDemo를
%    사용해 본 뒤, 나만의 Kinect 탐험을 시작하세요.
%
% 현재 Kinect 저수준 드라이버는 아직 초기 프로토타입이므로 간헐적인 버그나 이상한 동작이 발생할 수 있습니다.
%
%
% GNU/Linux:
% ----------
%
% NeuroDebian 프로젝트에서 제공하는 Psychtoolbox 배포판(http://neuro.debian.net) 사용 중이라면 할 일이
% 없습니다. 거의 그냥 작동(tm)해야 합니다. 아니, 거의요: 2단계로 건너뛰세요. 그렇지 않다면 다음 1단계가 필요합니다:
%
% 1. Ubuntu Linux 10.04 LTS 이상이 설치되어 있다면, 터미널 창을 열고 요청 시 관리자 비밀번호를 입력하면서 다음 명령
%    시퀀스를 입력하세요. (Debian 4.0 이상에서도 같은 절차입니다)
%
%    a) http://neuro.debian.net#how-to-use-this-repository에 설명된 대로 NeuroDebian
%       저장소를 소프트웨어 소스에 추가하세요.
%    b) sudo apt-get update
%    c) sudo apt-get install freenect
%    d) sudo adduser YOURNAME video
%       --> (YOURNAME)은 사용자 로그인 이름입니다!
%    e) 로그아웃한 후 다시 로그인하세요.
%
% Debian이 아니거나 Ubuntu Linux 배포판이 아닌 경우, 시스템이 제공하는 방법으로 버전 0.1.2와 호환되는
% libfreenect 버전을 설치해야 합니다. "원래의" XBOX-360 kinect만 사용하는 대신 Windows용 Kinect도 함께
% 사용하려면 libfreenect 버전 0.2 이상이 필요합니다. libfreenect 버전 0.2 이상을 사용하면 다음 설정 단계 2를
% 건너뛸 수도 있습니다:
%
% 2. Kinect는 이제 Matlab 또는 Octave 내에서 사용할 수 있습니다. 거의 다 된 셈입니다. Linux 커널 버전 3.0
%    이상인 시스템에서는 Kinect의 비디오 카메라와 마이크를 일반 사운드 및 비디오 장치처럼 사용할 수 있습니다. 예를 들어
%    Psychtoolbox의 videocapture 및 녹화 함수나 다른 비디오 앱(Skype 등)에서 사용할 수 있습니다. 하지만 이렇게
%    하면 우리 PsychKinect() 드라이버가 Kinect를 사용하지 못하게 됩니다. 우리 드라이버나 다른 Kinect 전용
%    소프트웨어로 Kinect를 3D 깊이 카메라로 사용하려면 표준 Linux kinect 드라이버 "gspca_kinect"를 블랙리스트에
%    올려 비활성화해야 합니다. Ubuntu Linux(그리고 아마 대부분의 다른 배포판)에서는 Psychtoolbox의
%    PsychContributed 폴더에 있는 linux_blacklist_kinectvideo 파일을 root 사용자로 Linux
%    /etc/modprobe.d/ 디렉터리에 복사하면 됩니다. 관리자 권한이 있는 사용자로 로그인한 상태에서 이 함수
%    InstallKinect를 실행하고 비밀번호를 그냥 입력하는 것이 가장 간단합니다(스크립트가 sudo 명령을 호출하기 때문입니다).
%
% 3. 이 절차를 마치면 Kinect를 Psychtoolbox에서 완전히 사용할 수 있어야 합니다.
%
%
% Mac OS/X:
% ---------
%
% http://openkinect.org/wiki/Getting_Started의 OS/X 섹션을 참고하세요. 이 기능이 작동하려면
% libfreenect 버전 0.1.2 이상이나 호환 버전이 필요합니다.
%
% OSX에서 이 라이브러리들을 구하는 가장 쉬운 방법은 Homebrew를 이용하는 것입니다. 다음에서 받으세요:
% http://mxcl.github.com/homebrew
%
% Homebrew를 설치한 후에는 "brew install libfreenect"를 실행하기 전에 먼저 "brew install automake",
% "brew install autoconfig", 그리고 경우에 따라 cmake를 실행해야 합니다.
%
% "원래의" XBOX-360 kinect만 사용하는 대신 Windows용 Kinect도 함께 사용하려면 libfreenect 버전 0.3
% 이상이 필요합니다.
%     
% PsychKinectCore는 이 두 라이브러리에 동적으로 링크됩니다. LGPLv2 요구 사항 때문에 libusb-1.0.0의 해당 소스
% 코드도 함께 배포해야 하므로, 현재로서는 이들을 배포하지 않습니다.
%     
%
% 주의 사항:
% --------
%
% 이것은 아직 초기 프로토타입 소프트웨어이므로 버그, 문제점, 일시적인 오류가 발생할 수 있습니다.
%
% Kinect 드라이버는 "Microsoft XBox Kinect"와 함께 성공적으로 테스트되었습니다. 이 버전은
% libfreenect-0.1.2 라이브러리의 지원 부족으로 인해 "Microsoft Kinect for Windows"에서는 아직 작동하지
% 않습니다.
%
% 다른 시스템용 설치 지침은 http://openkinect.org/wiki/Getting_Started에서 확인할 수 있습니다.
%
%
% 라이선스: 드라이버는 여러 구성 요소로 이루어져 있으며, 서로 다른 자유 소프트웨어/오픈 소스 라이선스에 따라 라이선스가 부여됩니다.
% 드라이버는 OpenKinect 커뮤니티 구성원인 각 개발자가 개발하고 사용자에게 라이선스를 부여합니다. 저작권, 작성자, 크레디트 등은
% 각각의 웹 사이트와 라이선스를 참조하세요:
%
% libusb - 기반이 되는 USB 통신 라이브러리는 LGPL 라이선스로 배포됩니다. libfreenect - Kinect 드라이버는
% GPLv2 또는 Apache 라이선스 중 선택하여 이중 라이선스로 제공됩니다.
%
% Kinect 드라이버의 Windows 버전과 libusb의 소스 코드는 GIT 저장소에서 Psychtoolbox의 C 소스 코드를 체크아웃한
% 후(지침은 "help UseTheSource" 참조) 다음 위치에서 zip 파일로 찾을 수 있습니다:
%
% Psychtoolbox-3/PsychSourceGL/Cohorts/Kinect-v16-withsource.zip
%
% libfreenect(Unix, 즉 Linux / MacOS/X)의 소스 코드는 다음 위치에서 찾을 수 있습니다:
%
% 웹: http://openkinect.org/wiki/Contributing_Code
%
% libusb-1.0의 소스 코드는 다음 위치에서 찾을 수 있습니다:
%
% 웹: http://www.libusb.org/
%

%
%
%
%   537  locate fwfetcher.py
%   538  python /Library/Caches/Homebrew/libfreenect--git/src/fwfetcher.py
%   539  ls audios.bin
%   540  history
%   541  mv audios.bin /usr/local/share/libfreenect/

if ~IsLinux
    fprintf('Executing InstallKinect only makes sense on Linux. Doing nothing.\n');
    return;
end

cmd = ['sudo cp ' PsychtoolboxRoot '/PsychContributed/linux_blacklist_kinectvideo /etc/modprobe.d/'];
fprintf('Will copy the Kinect video driver blacklist file to your system. This will require\n');
fprintf('administrator root permission. Please enter your admin password now. You will likely\n');
fprintf('not see any visual feedback until you pressed ENTER and entered a valid password.\n');
drawnow;
[rc, msg] = system(cmd);
if rc == 0
    fprintf('Success! Now disabling the Kinect video driver. If this does not complete within a second,\n');
    fprintf('you may need to blindly type your password again + ENTER, but usually it just completes.\n');
    drawnow;
    [rc, msg] = system('sudo rmmod gspca_kinect');
    if rc == 0
        fprintf('Success! Your Kinect should now be usable by Psychtoolbox PsychKinect driver.\n');
    else
        fprintf('Failed! Maybe retry? Other than that, unplug your Kinect and reboot your machine to make it work.\n');
        fprintf('Reported error was: %s\n', msg);
    end
else
    fprintf('Failed! Maybe retry? Or ask a system administrator for help.\n');
    fprintf('Reported error was: %s\n', msg);
end

fprintf('If you want to enable use of Kinect as a regular webcam again, type the\n');
fprintf('following: sudo rm /etc/modprobe.d/linux_blacklist_kinectvideo\n');
fprintf('After that, unplug and replug your Kinect, or maybe reboot your machine.\n\n');

return;
