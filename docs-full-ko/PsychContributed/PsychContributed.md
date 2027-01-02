# PsychContributed — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychContributed
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychContributed — 사용자 기여 스크립트와 서드파티 도구 폴더](../../docs/PsychContributed/PsychContributed.md)

---

##### > Psychtoolbox > PsychContributed

`Psychtoolbox:PsychContributed`

Psychtoolbox 사용자가 기여한 스크립트 및 소프트웨어와 Psychtoolbox에서 사용되는 서드파티 도구 및 소프트웨어입니다. 이러한 서드파티 도구들은 Psychtoolbox와 함께 배포하는 것은 허용하지만 반드시 자유 소프트웨어나 오픈소스는 아닌 서로 다른 라이선스의 적용을 받습니다. 개별 기여물의 정확한 라이선스 조건은 아래 설명 또는 각 함수의 도움말 파일을 참조하십시오.

**참고(NOTE):** `PsychContributed` 폴더의 모든 콘텐츠는 Psychtoolbox 개발자에 의해 공식적으로 지원되지 않으며 반드시 테스트된 것도 아닙니다.

이는 사용자의 환경에서 동작한다거나, 운영체제 업그레이드 이후에도 계속 동작할 것이라는 어떠한 보장도 없이 "있는 그대로(as is)" 제공됩니다. 문제가 발생하면 전적으로 스스로 해결해야 합니다!

또한 이 폴더의 코드는 사전 예고 없이 언제든 어떤 이유로든 제거되거나, 하위 호환되지 않는 방식으로 기능 또는 호출 구문이 변경될 수 있습니다.

**본인 책임하에 사용하십시오!**

- `linux_blacklist_kinectvideo`: `/etc/modprobe.conf/` 디렉터리에 복사하는 Linux용 블랙리스트 파일입니다. Microsoft Kinect 장치에 대한 Linux 표준 비디오 드라이버를 비활성화하여 `PsychKinect()` 드라이버 등으로 Kinect를 사용할 수 있게 합니다. `'help InstallKinect'`를 참조하십시오.
- `ATIRadeonperf`: `ATIRadeonperf_Linux`와 `ATIRadeonperf_Windows.exe`는 `PsychGPUControl()` 함수에서 `system()` 호출을 통해 헬퍼로 실행되는 컴파일된 Linux 및 Windows 실행 파일로, 시스템 셸에서 별도 프로세스로 실행됩니다.
  이 바이너리들은 ATI/AMD의 독점 저수준 API를 사용하여 `PsychGPUControl()`을 대신해 실제 GPU 설정 작업을 수행합니다. 해당 API는 등록된 개발자에게 AMD/ATI에서 로열티 무료 "ADL SDK"로 제공됩니다. SDK 라이선스는 SDK를 사용한 실행 파일의 재배포는 허용하지만 소스 코드 형태의 재배포는 허용하지 않습니다. 이 때문에 이 도구들은 오픈소스나 자유 소프트웨어 라이선스가 아닌 사전 컴파일된 바이너리 형태로만 제공됩니다. Mario Kleiner가 컴파일했으므로 이 도구에 대한 추가 질문은 그에게 문의하십시오.
- `AutoBrightness`: **구식(Obsolete):** 대신 `MacDisplaySettings()`를 사용하십시오.
  헬퍼 함수 `AutoBrightness`는 Apple OS X에서 "자동으로 밝기 조절(Automatically adjust brightness)" 설정을 제어할 수 있게 해 줍니다(즉, 주변광에 따라 디스플레이 밝기를 자동 조절할지 여부 제어). 이 작업에 AppleScript를 사용하며, 향후 OS X 버전에서는 안정적으로 동작하지 않을 수 있고 다른 운영체제에서는 동작하지 않습니다. OS X 10.10에서 테스트되었으며 Denis Pelli가 기여했습니다.
- `Eduloggers/`: https://neulog.com 의 Edulogger 장치에 접근하기 위한 간단한 함수들입니다.
- `Kinect-v16-WindowsDrivers.zip`: Windows에서 Microsoft XBOX Kinect를 사용하는 데 필요한 Microsoft Windows 드라이버와 설치 프로그램이 담긴 zip 파일입니다. 자세한 내용은 `"help PsychKinect"`를 입력하십시오. 대응하는 소스 코드는 `PsychSourceGL/Cohorts/Kinect-v16-withsource.zip` 파일에 들어 있습니다.
- `MacDisplaySettings`: 안정적인 디스플레이 설정으로 보정 및 사용자 테스트를 수행할 수 있도록 macOS의 디스플레이 사용자 맞춤 설정을 일시적으로 재정의합니다.
- `x64/libusb-1.0.dll`: 64비트 MATLAB/Octave/Python용 64비트 Windows 버전 `libusb-1.0`으로, https://libusb.info 에서 가져왔습니다. 이 DLL은 MS-Windows의 64비트 `PsychHID`에서 사용되며 LGPL v2+ 라이선스로 배포됩니다. 원한다면 위 웹사이트에서 더 최신 버전의 DLL을 받을 수 있습니다.
- `libusb-1.0.dll`: `PsychContributed` 폴더 자체에 있는 `libusb-1.0.dll`은 32비트 Octave/Python용 대응 사본입니다.
  MS-Windows용 32비트 및 64비트 `libusb-1.0.dll`의 대응 소스 코드는 전체 Psychtoolbox 소스를 내려받은 뒤(`help UseTheSource`) `PsychSourceGL/Cohorts/libusb1-win32/` 하위 폴더에서 찾을 수 있습니다.
- `simplepsychtoolboxsetup.sh`: OS X 우선순위를 구성하는 스크립트입니다. **더 이상 사용하지 마십시오!**
- `ple`: 스크립트가 `rethrow()` 또는 `psychrethrow()`로 종료될 때 스택 트레이스를 포함한 유용한 디버깅 출력을 표시합니다. 저작권 정보는 `help ple`를 참조하십시오.
- `read_rle_rgbe`: RLE 인코딩된 RGBE 고동적범위(HDR) 이미지 읽기 루틴입니다. 저작권 및 저자 정보는 `help read_rle_rgbe`를 참조하십시오. 사용자 스크립트에 권장되는 함수인 `ReadHDR`의 헬퍼 루틴입니다.
- `vcredist_x64_2015-2019.exe`: Microsoft Visual C++ 2015-2019 런타임 64비트 재배포 가능 패키지 설치 프로그램입니다. Microsoft Windows에서 64비트 MATLAB용 Psychtoolbox를 사용하려면 반드시 이를 사용해 Visual C 런타임을 설치해야 합니다.
- `vcredist_x64_2010.exe`: Microsoft Visual C++ 2010 런타임 64비트 재배포 가능 패키지 설치 프로그램입니다. Microsoft Windows에서 64비트 MATLAB용 Psychtoolbox를 사용할 때 Visual C 런타임 설치를 위해 필요할 수 있습니다.
- `WinJoystickMex`: Mario Kleiner가 작성한 MS-Windows용 조이스틱 위치 및 버튼 상태 기본 조회용 매우 단순/기초적인 조이스틱 드라이버입니다. GPLv2 라이선스로 기여되었습니다.
- `WinTab/`: Microsoft Windows 운영체제에서 WinTab API를 통해 터치/디지타이저 태블릿을 제어하기 위한 (공식 지원되지 않는!) `WinTabMex` MEX 파일 드라이버(및 C 소스 코드)가 들어 있는 폴더입니다. 기본 사용 안내와 두 개의 M-파일 데모도 포함되어 있으며 Andrew Wilson이 기여했습니다.
- `gpuclockctrl`: Intel 64비트 Linux용으로 컴파일된 `gpuclockctrl` 버전입니다. 원래 FeralInteractive의 `gamemode` 패키지에 포함되어야 하지만 최소한 v1.3.1 PPA에서 누락되어 있었기 때문에 Ubuntu PPA가 수정될 때까지 임시 방편으로 자체 사본을 제공합니다. 적절한 경우 `PsychLinuxConfiguration`에 의해 자동 설치됩니다. 최소한 Ubuntu 18.04-LTS 및 19.04의 NVidia 및 AMD 그래픽 환경에서 동작합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/Contents.m`
