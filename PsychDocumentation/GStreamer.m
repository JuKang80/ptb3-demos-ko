% GStreamer - GStreamer 미디어 프레임워크의 설치 지침.
%
% Psychtoolbox는 모든 멀티미디어 관련 작업에 GStreamer 멀티미디어 프레임워크를 사용합니다. 항상 MS-Windows에서
% 필요하며, Matlab을 사용하는 macOS에서도 Screen('DrawText')를 통한 고품질 텍스트 렌더링을 위해 GStreamer가
% 필요합니다.
%
% 모든 동영상 재생, 동영상 제작, 비디오 캡처 및 비디오 녹화 작업은 GStreamer를 기반으로 합니다. 이러한 함수들은 시스템에
% GStreamer가 제대로 설치되어 있지 않으면 작동하지 않습니다. 단, Linux에서 firewire 및 USB-Vision
% DCAM/IIDC 머신 비전 카메라로부터의 비디오 캡처는 예외로, 여기서는 libdc1394를 통해 고성능 다중 카메라 캡처가
% 작동합니다('help VideoCaptureDC1394' 참조). 또한 GStreamer는 비디오 녹화에만 필요하며 실시간 캡처에는 필요하지
% 않습니다.
%
% Linux에서는 최소 GStreamer 버전 1.8이 필요하고, MS-Windows에서는 최소 버전 1.22.0, macOS에서는 최소 버전
% 1.18.5가 필요하지만, 저희가 테스트한 1 시리즈의 최신 안정 버전을 사용할 것을 권장합니다(아래 링크 참조).
%
% Linux에서 제한적인 HDR 재생을 지원하려면 최소 GStreamer 버전 1.16과 재생 스크립트에 대한 일부 특별한 수정이
% 필요합니다(예: Ubuntu 20.04-LTS에 포함된 것). Linux에서 HDR 재생을 완전히 지원하려면 최소 버전 1.18이
% 필요합니다(예: Ubuntu 22.04-LTS에 포함된 것). macOS에서는 macOS 운영 체제의 한계, 즉 Apple OpenGL
% 구현이 충분히 발전하지 못했기 때문에 HDR 재생은 아직 지원되지 않습니다.
%
% 설치 지침:
%
%
% GNU/Linux:
%
% 대부분의 괜찮은 Linux 배포판은 패키지 관리 시스템에 GStreamer-1 지원을 포함하고 있으므로, 시스템의 소프트웨어 관리 도구를
% 통해 쉽게 설치할 수 있습니다. NeuroDebian을 통해 PTB를 설치하면, 라이선스나 특허 제한이 있을 수 있는 일부 선택적 패키지를
% 제외하고 대부분의 GStreamer 패키지가 자동으로 설치되므로 계속 읽어 보십시오.
%
% MP3와 MP4 같은 모든 일반적인 오디오 및 비디오 파일 형식을 재생하려면 추가 플러그인 패키지를 설치해야 할 수 있습니다.
% 고품질(DivX, H.264)의 비디오 또는 동영상 녹화에도 이런 형식을 지원하는 추가 플러그인 패키지의 최신 버전이 필요할 수 있습니다.
% 지구상 일부 지역에 적용되는 라이선스 및 특허 조항 때문에 이런 패키지는 기본적으로 설치되지 않을 수 있습니다. 사용하는 형식에 따라
% 시스템에 직접 추가해야 할 수도 있습니다.
%
% 간단한 테스트로는 SimpleMovieDemo를 실행해 보는 방법이 있습니다. 실행에 실패하거나 소리만 나고 비디오가 재생되지 않는다면 일부
% 플러그인, 예를 들어 중요한 "gst-libav" 플러그인이 누락된 것입니다. 최소한의 HDR 재생 지원에는 Ubuntu 20.04 LTS로
% 충분합니다. 완전한 HDR 재생 지원을 위해서는 Ubuntu 22.04 LTS, 또는 서드파티에서 제공하는 GStreamer 1.18+
% 패키지, 또는 소스에서 빌드한 패키지가 필요합니다.
%
%
% MS-Windows 및 Apple macOS:
%
% macOS: 멀티미디어 기능을 사용하려는 경우나, 품질이 낮고 공식적으로 지원되지 않는 레거시 Apple CoreText 텍스트 렌더러 대신
% 일관되고 빠르며 고품질의 텍스트 렌더링을 제공하는 고품질 텍스트 렌더러를 Matlab과 함께 사용하려는 경우에는 GStreamer를
% 반드시 설치해야 합니다.
%
% 이런 기능을 사용할 의도가 없다면 macOS에서 GStreamer 설치는 선택 사항입니다. Screen은 정상적으로 동작하지만, 멀티미디어
% 함수를 사용하려고 하면 오류 메시지와 함께 중단됩니다.
%
% MS-Windows: 멀티미디어 기능을 사용하든 하지 않든 GStreamer를 설치해야 합니다. GStreamer가 설치되어 있지 않으면
% Screen() mex 파일이 전혀 동작하지 않기 때문입니다! GStreamer의 64-Bit MSVC 변형 중 최소 버전 1.22.0을
% 설치해야 합니다.
%
% GStreamer 문제를 해결하는 방법에 대한 FAQ 항목은 다음과 같습니다:
%
% <https://github.com/Psychtoolbox-3/Psychtoolbox-3/wiki/FAQ#how-to-resolve-gstreamer-problems>
%
% 참고: GStreamer가 일부 플러그인을 찾을 수 없다고 불평하는 경우, 예를 들어 GStreamer 설정 문제로 비디오 재생이 되지 않는
% 경우에는 GStreamer 플러그인 레지스트리를 삭제하여 해당 데이터베이스를 강제로 재구축하게 하는 것이 도움이 될 수 있습니다. 예를 들어
% Windows-10에서 로그인 사용자 이름이 Bob이라면 아마도 다음 파일을 삭제해야 할 것입니다:
%
% 'C:\Users\Bob\AppData\Local\Microsoft\Windows\INetCache\gstreamer-1.0\registry.x86_64-msvc.bin'
%
%
% 다음에서 최신 64-Bit("x86_64") GStreamer 런타임을 다운로드하여 설치하세요:
%
% <http://gstreamer.freedesktop.org/download/>
%
% 다음 GStreamer 런타임 패키지는 2023년 9월 기준으로 Psychtoolbox 3.0.19.4와의 호환성을 간단히 테스트했습니다:
%
% MS-Windows: 64비트 Matlab/Octave와 함께 사용하는 64비트 Intel MSVC 런타임 v1.22.5입니다.
%
% <https://gstreamer.freedesktop.org/data/pkg/windows/1.22.5/msvc/gstreamer-1.0-msvc-x86_64-1.22.5.msi>
%
% 반드시 GStreamer의 MinGW64 변형이 아닌 MSVC 변형을 설치해야 합니다!
%
%
% Apple macOS: 가장 오래된 런타임 v1.18.5:
%
% <https://gstreamer.freedesktop.org/data/pkg/osx/1.18.5/gstreamer-1.0-1.18.5-x86_64.pkg>
%
% 또한 테스트되었으며 성능이 더 높고 더 최신일 가능성이 있지만, 적어도 MacBookPro 2017 내장 카메라에서는
% VideoRecordingDemo.m에서 충돌하는 것으로 알려진 버전은 v1.22.1입니다.
%
% <https://gstreamer.freedesktop.org/data/pkg/osx/1.22.1/gstreamer-1.0-1.22.1-universal.pkg>
%
% 설치 프로그램이 설치할 구성 요소를 선택하라고 요청하면 "전체 설치" 또는 "완전 설치"를 선택하고, 해당 옵션이 없으면 "기본 설치" 같은
% 대신 "사용자 지정 설치"를 선택하세요. 그런 다음 "사용자 지정 설치"를 선택했다면 표시된 설치 패키지 목록에서 모든 동영상 형식과 모든
% 기능을 지원받으려면 모든 구성 요소를 수동으로 선택하세요. 그렇게 하지 않으면 H264 비디오 같은 인기 있는 동영상 형식이 전혀 재생되지
% 않거나, 비디오 녹화/비디오 캡처 및 유사한 기능이 작동하지 않을 수 있습니다. 실제로 SimpleMovieDemo 같은 자체 데모조차도
% 모든 코덱이 설치되어 있지 않으면 실패합니다! -> SimpleMovieDemo가 작동하지 않는다면 가장 가능성 높은 원인은 설치할
% GStreamer 패키지를 전부 선택하지 않은 것이므로, 설치 프로그램을 다시 시작하고 전체 패키지 세트로 설치를 반복하세요.
%
