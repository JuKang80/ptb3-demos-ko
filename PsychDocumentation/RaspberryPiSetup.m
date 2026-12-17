% RaspberryPiSetup -- Psychtoolbox를 최적으로 설정하는 방법.
%
% RaspberryPi에는 Psychtoolbox-3에서 시각 및 청각 자극에 의미 있게 사용하기에 적합한 기능을 갖춘 두 가지 주요 제품군이
% 있습니다. 구형 변종인 RaspberryPi 2와 3, 그리고 새로운 RaspberryPi 4/400/5 제품군입니다.
%
% Psychtoolbox는 현재 공식 RaspberryPi Linux 운영체제 배포판인 "RaspberryPi OS"(RPi OS)의 최신
% 버전에서만 테스트되고 있으며, 이 배포판은 이전 이름 "Raspbian"으로도 알려져 있습니다. 현재 Psychtoolbox는 64비트
% 프로세서에서도 DownloadPsychtoolbox 등을 통해 저희가 직접 제공하는 구버전/레거시 32비트 RPi OS 버전 11만
% 지원합니다. 현재 PTB가 지원할 버전은 최신 안정판 RPi OS 11 + GNU/Octave이며, RPi OS의 개발 및 업데이트를 면밀히
% 추적하지는 않기 때문에 다소 여유를 두고 있습니다. RPi OS 자체도
% "sudo apt install octave-psychtoolbox-3"를 통해 설치할 수 있는 Psychtoolbox 버전을 제공하며,
% 64비트 RPi OS는 이러한 패키지를 64비트 패키지로 제공합니다. RaspberryPi용 Ubuntu처럼 RaspberryPi용
% 다른 Linux 배포판들도 "sudo apt install octave-psychtoolbox-3" 방식을 통해 Psychtoolbox 패키지를
% 32비트 또는 64비트 변형으로 제공합니다. 이러한 패키지들은 아마도 잘 작동하겠지만, 현재 Psychtoolbox
% 개발자들이 테스트하지 않으며 질문이나 문제가 발생해도
% 지원하지 않습니다. 이 패키지들은 NeuroDebian 유지관리자들이 관리하며, Linux 배포판은 일반적으로 배포판이 출시되기 전 어느
% 시점에 가장 최신이었던 PTB 버전을 제공하기 때문에 현재 PTB 베타 릴리스에 비해 상당히 오래된 경우가 많습니다. 이러한 패키지들은 최초
% 배포판 출시 이후에는 버그 수정조차 업데이트되지 않습니다. 예를 들어, 2022년 말의 RPi OS는 Psychtoolbox 3.0.17
% 변형을 제공하는 반면, PTB 베타는 현재 버전 3.0.19 이상입니다.
%
% RaspberryPi 2B는 Psychtoolbox와의 호환성을 테스트했습니다. 테스트 시스템은 1 GB RAM을 갖춘 RaspberryPi
% 2B입니다. RaspberryPi 2와 3의 다른 모델도 동등하게(또는 더 강력한 RaspberryPi 3에서는 더 잘) 작동할 것으로
% 예상되지만 테스트되지는 않았습니다. 제공되는 기능은 다음과 같습니다.
%
% - 40핀 디지털 i/o(예: TTL 트리거 송신 또는 수신, 하드웨어 인터페이싱 등). 사용 방법은
%   RaspberryPiGPIODemo.m을 참조하세요.
%
% - 헤드폰 잭을 통한 괜찮은 지연 시간과 우수한 타이밍의 스테레오 오디오 출력이 작동합니다. VPixx Datapixx를 사용하여 테스트하고
%   검증했습니다. UAC 규격의 USB 오디오 카드를 통한 오디오 출력 또는 입력이 작동합니다.
%
% - 외부 USB 연결 웹캠을 통한 비디오 캡처가 작동합니다.
%
% - HDMI를 통한 단일 디스플레이 지원으로 최대 1920x1080 픽셀의 Full HD를 지원하며, 8비트 색 정밀도(표준
%   24비트 색심도, 약 1,680만 가지 색상) 또는 빨강, 초록, 파랑, 회색의 256단계를 제공합니다. 부동 소수점 프레임버퍼나 텍스처는 지원하지
%   않으므로, 그러한 버퍼를 필요로 하는 자극 그리기나 후처리도 지원하지 않습니다.
%
%
% RaspberryPi 4와 키보드 폼 팩터 변형인 RaspberryPi 400은 더 많은 RAM과 더 빠른 프로세서 및 그래픽을 제공할 뿐만
% 아니라 다음도 지원합니다.
%
% - 40핀 디지털 i/o(예: TTL 트리거 송신 또는 수신, 하드웨어 인터페이싱 등)를 지원합니다. 사용 방법은
%   RaspberryPiGPIODemo.m을 참고하세요. 아직 테스트되지 않았지만 RaspberryPi 2 및 3에서와 동일하게 작동해야
%   합니다.
%
% - 헤드폰 잭이 있는 모델에서는 RPi 2와 3처럼 스테레오 출력이 작동할 것으로 보입니다. 아직 저희가 테스트하지는 않았지만 작동한다고
%   가정하는 것이 합리적입니다.
%
% - HDMI 오디오를 통한 오디오 출력: Chrome 웹브라우저를 사용한 비디오 재생과 Psychtoolbox 내장 GStreamer 기반
%   동영상/비디오/오디오 재생 엔진에서 작동하는 것으로 테스트되었습니다. 소리가 포함된 동영상이나 .wav, .mp3, .ogg 오디오 등
%   GStreamer의 플러그인 모음에서 지원하는 일반적인 형식의 사운드 파일을 재생할 수 있습니다. 또한 PsychPortAudio
%   드라이버에서도 작동합니다.
%
% - UAC 규격을 준수하는 USB 오디오 카드를 통한 오디오 출력 또는 입력이 작동합니다.
%
% - 외부 USB 연결 웹캠을 사용한 비디오 캡처가 작동합니다.
%
% - 두 개의 micro-HDMI 커넥터를 통한 듀얼 디스플레이 지원으로 최대 4k UHD 해상도를 지원하지만, 4k 3840x2160
%   해상도는 기본적으로 30 Hz 재생률로 제한됩니다. 2560x1440 해상도는 60 Hz로 작동하며, 1920x1080 정도는 100
%   Hz 또는 그보다 조금 더 높은 재생률에 도달할 수 있어야 합니다. 출력은 원칙적으로 충분한 비디오 대역폭이 있다면 10비트 및 12비트
%   딥 컬러를 지원할 수 있지만, 2023년 12월 및 Linux 6.1 기준으로는 감마 테이블이 아직 지원되지 않고 프레임버퍼 픽셀의
%   아이덴티티 통과만 가능하며 프레임버퍼의 최대 해상도가 10 bpc이므로 12비트 출력은 아직 그리 유용하지 않습니다. 따라서 12비트
%   출력을 선택하는 것은 아직 실질적으로 측정 가능한 이점이 없으며 비디오 대역폭만 낭비하는 것입니다.
%
%   두 번째 micro-HDMI 어댑터 케이블이 없어 아직까지는 단일 디스플레이 작동만 테스트되었습니다.
%
%   새로운 VideoCore-6 GPU는 RPi 2와 3에서 구형 VideoCore 4 GPU보다 성능이 약간 더 높습니다. 더 중요한 점은
%   이 GPU가 완전한 32비트 부동 소수점 프레임버퍼와 텍스처를 지원하지만, 프레임버퍼 블렌딩/알파 블렌딩은 16비트 부동 소수점
%   프레임버퍼에서만 지원된다는 제약이 있다는 것입니다. 이로 인해 더 복잡한 시각 자극을 위한 많은 새로운 사용 사례가 열리는데, 예를 들어
%   AdditiveBlendingForLinearSuperpositionTutorial.m 데모가 작동하게 되며 MorphDemo와
%   MorphTextureDemo, FDFDemo, GarboriumDemo, ProceduralGarboriumDemo 및 다양한 복잡한
%   셰이더 기반 또는 알파 블렌딩 기반 자극도 가능해집니다. 또한 50달러짜리 마이크로컴퓨터로 수천 달러짜리 자극 장치를 구동할 의향이
%   있다면 VPixx의 고급 시각 자극 장치와 디스플레이 장치를 최대한 활용할 수 있습니다. 물론 정확도는 뛰어나지만, 성능은 Intel,
%   AMD 또는 NVidia의 데스크톱이나 노트북 그래픽 카드보다 더 제한적입니다.
%
%   테스트 결과 알파 블렌딩을 사용하지 않고 생성된 자극은 VPixx 또는 CRS 시각 자극 장치의 완전한 16비트 또는 14비트 정밀도로
%   출력할 수 있으며, 16비트 부동 소수점 프레임버퍼로 알파 블렌딩을 통해 생성된 자극은 특정 자극에 따라 최대 11비트 정밀도에 도달할
%   수 있습니다.
%
%   2023년 12월 기준으로, 특수 자극 장치 없이 일반 디스플레이로 출력할 때 정밀도는 현재 RPi OS 11과 RPi OS 12에서 8
%   bpc로 제한됩니다.
%
%   하지만 RaspberryPi 4 이상(RaspberryPi 400으로 테스트됨)에서는 Mesa 버전 23.3.1 이상을 수동으로
%   설치하면(예: 직접 컴파일하거나 PiKISS 또는 유사한 도구를 통해 제3자 소스에서 구하는 방법) 일반적인 XOrgConfCreator
%   설정을 통해 10 bpc 출력을 달성할 수 있습니다.
%
%   HD 전체 비디오를 24fps~30fps로 재생할 수 있으며, RaspberryPi 4/400에서는 최대 50fps까지 안정적으로, 소리
%   없이 거의 60fps까지 재생할 수 있습니다. RaspberryPi 5에서는 적절히 인코딩된 동영상과 적절한 재생 설정을 갖춘 경우 더
%   높은 안정적 fps로 재생할 가능성이 있습니다. H264로 인코딩된 동영상 재생에는 기본적으로 내장 H264 하드웨어 디코더가
%   사용되지만, RPi 400에서 테스트한 결과 소프트웨어 디코더를 강제로 사용하면 더 높은 성능을 얻을 수 있었습니다! 이에 대해서는
%   specialFlags1 설정 4를 참고하세요. 고해상도 동영상에서 좋은 성능을 내려면 Screen('OpenMovie')에서
%   'pixelFormat'을 명시적으로 6으로 지정해야 합니다. 기본 설정에서는 동영상 재생 속도가 매우 느려지는데, 예를 들어 HD 전체
%   콘텐츠의 경우 1-2fps 정도입니다. 또한 H264 하드웨어 디코더는 콘텐츠 인코딩이 적절해야 하는 까다로운 조건이 있습니다.
%   YouTube 등 전문적으로 인코딩된 소스의 영상은 재생되지만, 인코딩이 잘못된 영상은 재생되지 않을 수 있습니다. 그 밖의 많은 동영상
%   포맷은 소프트웨어 디코딩으로 재생되며 성능이 다소 낮을 수 있습니다. 요약하면, 재생 매개변수와 인코딩을 모두 올바르게 처리하면 HD
%   콘텐츠를 좋은 프레임레이트로 성능 좋게 재생할 수 있습니다. 그렇지 않으면 성능과 안정성 모두 경우에 따라 달라질 수 있습니다.
%
%   실험적인 Vulkan 디스플레이 지원을 활성화할 수도 있지만, 현재(2023년 12월 기준)로서는 의미 있는 이점이 없으며 성능만
%   낮아지고 시각 자극 타이밍과 타임스탬프가 깨집니다. 이를 활성화하려면 PiKISS를 사용해 RPi 4+용 최신 Vulkan 드라이버를
%   설치하는 방법에 대한 다음 지침을 따르면 됩니다. Mesa 23.1 이상의 드라이버를 설치하는 것이 중요합니다:
%   https://qengineering.eu/install-vulkan-on-raspberry-pi.html
%   그런 다음 zink OpenGL 드라이버를 사용해 다음과 같이 명령줄에서 Octave를 실행할 수 있습니다:
%   MESA_LOADER_DRIVER_OVERRIDE=zink octave
%
%
%   Psychtoolbox를 RPi OS와 함께 사용한다면 다음 설정 단계를 강력히 권장합니다:
%
%   1. RPi OS를 최신 버전 "sudo apt update" 및 "sudo apt upgrade"로 업데이트하세요.
%
%   2. Linux 커널이 최소한 6.1 이상의 버전인지 확인하세요. "uname -a"가 더 낮은 버전을 보고하면
%      "sudo rpi-update"를 통해 커널을 업그레이드하고 재부팅하세요. 이 단계는 RPiOS 12 이상에서는 일반적으로 필요하지 않으며,
%      해당 버전은 이미 충분히 최신 커널을 제공합니다.
%
%   3. 펌웨어 kms 비디오 드라이버에서 적절한 완전 오픈 소스 kms 비디오 드라이버로 전환하세요. 이를 위해
%      /boot/config.txt 파일의 끝부분에 있는 섹션을 편집한 후 재부팅하세요. RaspberryPi 1 / 2 / 3 / 4
%      / 400에서는 해당 섹션이 다음과 같아야 합니다:
%
%      dtoverlay=vc4-kms-v3d
%      max_framebuffers=2
%
%      dtoverlay 매개변수가 vc4-fkms-v3d 대신 vc4-kms-v3d로 설정되어야 한다는 점이 중요합니다.
%
%      참고: RPiOS 12에서는 이미 이 설정으로 구성되어 있으므로 이 단계는 더 이상 필요하지 않은 것으로 보입니다.
%
%   4. RPi OS 12에서는 RaspberryPi 4 / 400 이상 모델에서 실행할 경우, XOrg X-Server 대신 기본적으로
%      Wayland 디스플레이 서버("wayfire")가 사용됩니다. 이는 현재 Psychtoolbox 또는 다른 어떤 시각 과학
%      툴킷과도 호환되지 않습니다. 다음 단계를 통해 네이티브 XOrg X-Server를 사용하는 데스크톱 GUI로 수동으로 되돌려야
%      합니다:
%
%      a) 터미널에서 sudo raspi-config를 입력하세요.
%      b) Advanced Options > "A6 Wayland - Switch between Wayland and X backends"로
%         이동하세요.
%      c) "W1 X11 - OpenBox window manager with X11 backend"를 선택하세요.
%      d) OK로 확인하세요.
%      e) Finish를 선택하여 구성 도구를 종료하세요.
%      f) Raspberry Pi를 재부팅하세요.
%
%      또한, 화면 찢어짐과 잘못된 시각적 타이밍, 그리고 "pageflipping not being used for flips" 같은
%      경고와 함께 Psychtoolbox 동기화 실패를 피하기 위해 xcompmgr의 사용을 비활성화해야 합니다:
%
%      터미널에서 xcompmgr을 제거하려면 다음을 입력하세요:
%      killall xcompmgr; sudo apt remove xcompmgr
%
%      이렇게 하면 전체 화면 윈도우에서 시각 자극 타이밍이 정상적으로 작동하고 화면 찢어짐이 사라집니다. 다만 데스크톱의 일반 윈도우는
%      여전히 찢어지며, Psychtoolbox 윈도우의 투명도는 작동하지 않습니다. 찢어짐 없는 데스크톱과 Psychtoolbox
%      윈도우의 투명도를 모두 원한다면, 더 나은 X11 컴포지터로 Mutter를 설치할 수 있습니다.
%
%      훨씬 더 나은 데스크톱 컴포지터인 Mutter로 전환하려면:
%      sudo apt install mutter
%      다음 명령으로 데스크톱 설정 파일을 편집하세요:
%      sudo pico /etc/xdg/lxsession/LXDE-pi/desktop.conf
%      파일에서 다음 줄을
%           window_manager=openbox-lxde-pi
%      다음과 같이 바꿉니다.
%           window_manager=mutter
%      CTRL+o + Return으로 파일을 저장하세요. mutter로의 변경 사항을 적용하려면 로그아웃했다가 다시 로그인하세요.
%
%   5. 레거시 RPi OS 11 설정 단계: (RPi OS 12 이상에서는 필요 없음)
%
%      RaspberryPi 1/2/3에서는 화면 찢어짐과 잘못된 시각적 타이밍을 피하기 위해 xcompmgr의 사용을 비활성화해야
%      합니다(우리가 아는 한 RaspberryPi 4/400에서는 필요 없음):
%
%      터미널에서 sudo raspi-config를 입력하세요. Advanced Options > Compositor > xcompmgr composition manager로
%      이동하여 No를 선택한 후 Raspberry Pi를 재부팅하세요.
%
%   6. Psychtoolbox가 "broken timing"과 "pageflipping not being used"에 대해 심하게
%      불평하거나, 깜빡임/찢어짐 아티팩트 또는 기타 디스플레이 아티팩트가 관찰된다면, XOrgConfCreator와
%      XOrgConfSelector를 실행하여 커스텀 xorg.conf 파일을 설치하는 것이 좋습니다. 이 파일은 일부 하드웨어(예:
%      RaspberryPi 1/2/3)에서 RPi OS의 현재 제한 사항을 우회합니다. 변경 사항을 적용하려면 로그아웃 후 다시
%      로그인하거나 RaspberryPi를 재부팅하세요.
%
%   모든 설정 단계를 제대로 수행하고 만전을 기해 재부팅하면, 시각 자극은 매우 잘 작동해야 하며, 외부 측정 장비로 검증한 바와 같이
%   견고하고 신뢰할 수 있으며 1밀리초 미만의 정확도를 가진 시각 자극 개시 타임스탬프를 제공합니다.
%
%   일반적으로 RaspberryPi 마이크로컴퓨터는 신경과학 실험, 심지어 많은 시각 과학 패러다임에도 충분히 유능한 장치입니다. 내장된
%   GPIO 지원 덕분에 TTL 트리거나 기타 입출력을 주고받아야 할 때 특히 유용합니다.
%
%   RaspberryPi 장치와 관련한 Psychtoolbox 개선에 대한 추가 지원과 사용자 지원은 연구실의 재정적 후원 여부에 따라
%   달라집니다. 그때까지는 이 작업이 최소한의 노력으로 수행되는 것으로 간주하세요.
%
