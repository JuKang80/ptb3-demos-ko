% HybridGraphics -- 하이브리드 그래픽 노트북 지원.
%
% HybridGraphics의 최신 현황은 Psychtoolbox 웹사이트와 Wiki를 확인하십시오.
% 이 주제는 변화가 빨라, 특히 Linux에서는 이 문서의 내용이 빠르게 낡은
% 정보가 될 수 있습니다.
%
% 배경:
% -----
%
% 하이브리드 그래픽 노트북은 내장 그래픽 카드(GPU)를 두 개 가진 노트북입니다.
% 보통 한 카드는 전력 소비와 발열이 적어 노트북이 시원하게 유지되고 배터리
% 사용 시간이 길지만 성능은 상대적으로 낮은 통합 그래픽 칩(iGPU)입니다. 이
% 칩은 일반적인 데스크톱 GUI 사용, 동영상 시청, 기타 가벼운 그래픽 응용
% 프로그램에 충분합니다. 두 번째 카드는 개별 GPU(dGPU)라고 하며 훨씬 높은
% 성능을 제공하지만 전력을 더 많이 쓰고 열을 더 많이 내므로 노트북이 더
% 뜨거워지거나 더 많은 냉각이 필요해지고, 결국 배터리 사용 시간이 짧아집니다.
%
% 아이디어는 성능을 많이 요구하는 그래픽 집약적 응용 프로그램에는 dGPU를,
% 일상 작업에는 iGPU를 사용하여 고성능과 긴 배터리 사용 시간 중 하나를
% 선택하는 것입니다.
%
% 이런 노트북은 하드웨어 멀티플렉싱 방식(muxed)과 비멀티플렉싱 방식(muxless)의
% 두 가지 기본 형태가 있습니다. muxed 노트북은 iGPU나 dGPU를 비디오 출력(내장
% 평면 패널과 MiniDisplayPort, HDMI, DVI, VGA 같은 외부 비디오 커넥터)에
% 연결할 수 있는 전자 스위치를 갖습니다. 이 스위치는 소프트웨어로 제어하며 어느
% GPU가 디스플레이를 구동할지 선택할 수 있고, 나머지 GPU는 최대 절전을 위해
% 전원을 끕니다.
%
% macOS, Apple 하드웨어의 Linux 및 기타 muxed 노트북:
% ------------------------------------------------
%
% 2021년 기준으로 Apple의 과거와 현재 듀얼 GPU 노트북(NVidia 또는 AMD GPU가
% 들어간 Intel MacBookPro 계열)은 모두 muxed입니다. macOS를 쓰면 운영 체제가
% mux를 제어하여 적절한 GPU를 선택합니다. 가벼운 데스크톱과 2D 사용에서는
% iGPU가 활성화되어 있습니다. Psychtoolbox 같은 3D 응용 프로그램이 시작되면
% iGPU의 연결이 끊기고 전원이 꺼지며 dGPU에 전원이 들어오고 연결됩니다.
% Psychtoolbox 관점에서는 GPU가 실질적으로 하나, 즉 NVidia 또는 AMD 그래픽
% 카드인 dGPU만 있는 셈입니다. 몇 가지 끔찍한 버그(예: 최신 macOS 버전을 쓰는
% 2010 MacBookPro)를 빼면, macOS의 하이브리드 그래픽은 보통 "그냥
% 동작합니다".
%
% Apple MacBookPro에서 Linux를 쓰면, dGPU가 활성화된 상태로 노트북이 GPU 하나만
% 있는 기계처럼 동작하거나, Linux의 "vgaswitcheroo" 메커니즘으로 활성 GPU를
% 전환할 수 있습니다. mux가 장착된 다른 PC 노트북도 마찬가지입니다. 즉 성능과
% 전력 소비 사이의 균형을 수동으로 선택할 수 있습니다.
%
% 대부분의 최신 일반 PC 노트북은 muxless입니다. iGPU가 노트북 평면 패널과 외부
% 출력 양쪽의 비디오 출력에 고정 배선되어 있습니다. iGPU는 항상 활성 상태로
% 디스플레이를 구동하고 GUI 그리기와 2D 응용 프로그램 처리를 맡습니다. dGPU는
% 필요할 때 전원을 켜서 GPGPU 계산과 더 까다로운 2D, 비디오, 3D 응용
% 프로그램의 렌더링을 처리할 수 있습니다. dGPU가 디스플레이 출력에 연결되어
% 있지 않으므로, 렌더링한 이미지를 iGPU의 RAM으로 복사하고 iGPU가 dGPU를
% 대신해 화면에 표시합니다. 여기에는 상당한 오버헤드가 따릅니다.
% Screen('Flip')마다 dGPU에서 iGPU로 이미지 데이터를 복사하고 iGPU가 표시할 수
% 있는 형식으로 변환하는 데 수 밀리초가 걸립니다. 이런 이유로 muxless
% 노트북의 디스플레이 지연은 항상 더 길고 절대 그래픽 성능은 같은 모델의
% dGPU만 있는 노트북이나 muxless 노트북보다 낮습니다. 큰 문제는 dGPU의
% 렌더링을 iGPU의 표시와 제대로 동기화해야 한다는 점입니다. 이 동기화나
% 핸드셰이크를 구현하는 방식에 따라 시각 자극 제시 시점 타이밍과 타임스탬핑이
% 매우 불안정하고 부정확해질 수 있습니다.
%
% WINDOWS:
% --------
%
% Microsoft Windows에서는 비디오 게임류 응용 프로그램에서 좋은 프레임률을
% 유지하는 핸드셰이크 방식을 쓰지만, 시각 자극 제시 시점 타이밍과
% 타임스탬핑이 거의 항상 완전히 틀어지게 하며, 60 Hz 패널에서 +/- 33msec
% 범위의 오차가 관측됩니다. 즉 시각 타이밍이 조금이라도 중요하면 dGPU를 쓸 수
% 없습니다. Microsoft Windows의 muxless 노트북에서 할 수 있는 최선은
% 드라이버를 설정하여 dGPU를 끄고 모든 렌더링에 iGPU만 쓰게 한 뒤, iGPU
% 그래픽 드라이버에 버그가 너무 많지 않기를 바라는 것입니다. 특히 iGPU가
% Intel 그래픽 칩이면 이 기대는 자주 근거가 없습니다. Intel 그래픽은
% MS-Windows에서 일반 단일 GPU 노트북에서도 타이밍 버그가 꽤 자주 있습니다.
%
% LINUX:
% ------
%
% Linux에서는 2021년 12월 기준으로 좋은 성능과 신뢰할 수 있고 정확한 시각
% 타이밍 및 타임스탬핑을 모두 제공하는 방법을 구현하는 데 큰 진전이
% 있었습니다. 노트북 하드웨어 중 일부(전부는 아님!) 유형은 잘 동작할
% 것이지만, 모두 몇 가지 특별 설정이나 소프트웨어 업그레이드가 필요합니다.
%
% XServer 1.20.11 이상, Mesa 21.0.3 이상, Linux 5.11 이상을 권장합니다. 이
% 조합이 지원되는 모든 유형의 하이브리드 그래픽 노트북에서 최고 성능과 쉬운
% 설정을 제공하기 때문입니다. Ubuntu Linux 사용자는 새 설치 미디어로 Ubuntu
% 20.04.3 LTS를 바로 설치하거나 이전 Ubuntu 릴리스에서 20.04.3 LTS로
% 업그레이드한 뒤 다음과 같이 새 하드웨어 지원 스택(HWE)을 설치하면 됩니다.
%
% sudo apt install --install-recommends linux-lowlatency-hwe-20.04
%
% 20.04.3 LTS로 업그레이드한 뒤 자동으로 설치되어 있지 않다면 말입니다.
%
% 다음 절에서는 충분히 최신 커널, X-Server, Mesa를 갖췄다고 가정하고, 여러
% 유형의 하이브리드 그래픽 노트북에 대한 현재 지원 수준과 품질, 필요한 설정
% 단계를 설명합니다. muxless 하이브리드 그래픽 노트북에서 실행한다면
% Psychtoolbox가 커널 업그레이드가 필요한지 알려 줄 것입니다.
%
%
% * Intel iGPU와 NVidia dGPU를 조합한 노트북("NVidia Optimus" 모델):
%
%   "nouveau" 오픈 소스 그래픽 드라이버를 쓰면 완벽하게 동작할 것입니다.
%   적어도 서로 다른 노트북 세 대로 테스트한 결과는 그랬습니다. 자극은 어떤
%   아티팩트 없이 표시되고 타이밍과 타임스탬핑은 정확하고 신뢰할 수 있습니다.
%   다만 성능은 NVidia GPU 모델에 크게 의존하며, 최신 세대는 현재 상대적으로
%   낮은 성능만 제공합니다. Maxwell GPU 제품군(GeForce 800 시리즈) 이상의
%   NVidia GPU는 nouveau 오픈 소스 드라이버를 쓰면 Intel iGPU만 쓰는 것보다
%   성능 이득이 거의 없을 것이므로, 이후 모델의 이점을 얻으려면 독점
%   드라이버가 필요합니다.
%
%   이런 GPU를 NVidia 독점 드라이버로 쓰려면 495.44 이상 버전 드라이버를
%   고르십시오. 이전 드라이버(예: 450 시리즈)에서도 동작할 수 있지만
%   495.44 드라이버로만 "테스트"했습니다. Linux 5.11과 X-Server 1.20.11
%   이상을 강력히 권장합니다. 즉 Ubuntu 20.04.3-LTS에 HWE 스택과 모든
%   업데이트를 적용한 상태입니다.
%
%   Ubuntu에서는 "nvidia-settings" GUI 도구의 PRIME profiles 섹션에서 "high
%   performance" NVidia 그래픽, 표준 "power efficient" Intel 그래픽,
%   "on demand" Optimus 모드 사이를 전환할 수 있습니다. "On demand"를
%   선택하고 재부팅해야 합니다. 명령줄 도구 "prime-select ondemand"도 같은
%   선택을 합니다. 다른 선택에서도 동작할 수 있지만 그 경우 사용자 정의
%   xorg.conf 파일이 필요할 수 있습니다.
%
%   이제 렌더링에 Intel iGPU를 쓸지 NVidia dGPU를 쓸지 선택할 수 있을
%   것입니다.
%
%   "octave"나 "matlab"을 시작하면 Intel iGPU를 쓰게 되어 전력 소비가 낮고
%   PTB 기능을 모두 쓸 수 있지만 성능은 낮습니다.
%
%   다음과 같이 접두사를 붙여 "octave"나 "matlab"을 시작하면...
%
%   __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia octave
%   또는
%   __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia matlab
%
%   NVidia 고성능 GPU를 사용할 수 있으며, 대부분의 PTB 기능이 잘 동작합니다.
%
%   자극은 아티팩트 없이 표시되고 타이밍과 타임스탬핑은 정확하고 신뢰할 수
%   있어야 합니다. 성능도 좋아야 합니다. 다만 Intel iGPU + NVidia dGPU를 갖춘
%   최신 기계가 없어 실제로 테스트하지 못했고 코드 검토와 일부 실험 하드웨어
%   구성의 테스트 결과를 바탕으로 추정한 것이므로 "~해야 합니다"라는 표현에
%   주의하십시오.
%
%   이 Optimus / Prime render offload 사용 절차는 muxless 노트북에서
%   디스플레이 장치가 Intel iGPU에만 연결되어 있을 때 필요합니다. NVidia
%   dGPU에 직접 연결된 디스플레이라면 아마도 NVidia를 PRIME "Performance"
%   모드로 쓰거나 위의 특별 실행 명령 없이 실행해야 할 것입니다.
%
%
% * Intel iGPU와 AMD dGPU를 조합한 노트북("AMD Enduro" 모델):
%
%   앞서 설명한 대로 Ubuntu 20.04.3 LTS 이상에서 별도 설정 없이 매우 잘
%   동작할 것입니다.
%
%   다른 Linux 배포판을 쓴다면 Linux 커널 4.8.11 이상, X-Server 1.18 이상,
%   Mesa 17.0 이상을 설치하십시오.
%
%   AMD Enduro 하이브리드 그래픽은 PC 구성 세 가지로 테스트했습니다.
%
%   - Intel HD "Haswell desktop" 그래픽 칩 + AMD Radeon R9 380 Tonga Pro.
%   - Intel HD "Ivybridge desktop" 그래픽 칩 + AMD FireGL "Cedar".
%   - Intel HD 630 "Kabylake GT2" 그래픽 칩 + AMD Radeon Pro 560 "Polaris11"
%
%   자극은 아티팩트 없이 표시되고 타이밍과 타임스탬핑은 정확하고 신뢰할 수
%   있습니다. 성능도 좋습니다.
%
%
% * NVidia GPU 두 개(NVidia iGPU + NVidia dGPU)를 가진 노트북:
%
%   현재 공식 해법으로는 muxless가 동작하지 않을 것입니다 [1]. 하지만 최근의
%   muxless 노트북, 아니 실제로 듀얼 NVidia GPU를 쓰는 muxless 노트북 자체를
%   본 적이 없습니다. 알려진 듀얼 NVidia 노트북은 모두 상당히 오래되었고
%   (2010년 무렵 또는 그 이전) 하드웨어 mux를 쓰므로, Linux "vgaswitcheroo"
%   메커니즘으로 GPU를 전환하여 완벽한 결과를 얻을 수 있습니다.
%
%
% * AMD GPU 두 개(AMD iGPU + AMD dGPU, "AMD Enduro" 모델)를 가진 노트북:
%
%   적합한 AMD 듀얼 GPU 하드웨어가 없어 muxless는 테스트하지 않았지만, 코드
%   검토에 따르면 권장 Linux 5.11 이상에서 "Stoney", "Carrizo", "Raven2",
%   "Renoir", "Picasso", "VanGogh" 및 이후 유형의 AMD iGPU에서 동작할 것입니다.
%   기본적으로 최신 AMD Ryzen 프로세서가 들어간 노트북이나 PC의 대부분 통합
%   그래픽 칩(APU)이며, RavenRidge 1세대 iGPU를 쓰는 초기 모델은 예외입니다.
%   제품 사양을 확인하십시오. 다만 일반적으로 Ryzen 5 2000/3000 시리즈
%   기계는 문제가 있는 RavenRidge iGPU를 가질 수 있고, 최신 Ryzen 7 4000
%   시리즈는 더 현대적이고 적합한 iGPU를 가질 수 있습니다.
%
%   자극은 아티팩트 없이 표시되고 타이밍과 타임스탬핑은 정확하고 신뢰할 수
%   있어야 합니다. 성능도 좋아야 합니다.
%
%
% * AMD iGPU + NVidia dGPU("NVidia Optimus" 모델)를 가진 노트북:
%
%   Psychtoolbox 3.0.18.2 이상은 이 조합을 어느 정도 지원합니다. 설정은 위의
%   Intel iGPU + NVidia dGPU 절과 같습니다. 다만 적어도 Linux 5.16 기준 AMD
%   Linux 디스플레이 드라이버 amdgpu-kms의 현재 한계 때문에 적절한
%   페이지플립과 스캔아웃은 아직 지원하지 않습니다. Psychtoolbox는
%   디스플레이에 적절한 고품질 화상을 얻기 위해 Ubuntu/Gnome/KDE 데스크톱
%   GUI의 데스크톱 컴포지터를 사용하고 강제로 활성화해야 합니다. 적절한 시각
%   자극 제시 시점 타이밍과 타임스탬핑을 얻으려고 여러 편법을 시도할
%   것이지만, 자극 제시 시점 타임스탬프의 신뢰성은 Intel iGPU + NVidia
%   dGPU를 쓸 때만큼 좋고 100% 신뢰할 만하지는 않을 것입니다. 일부 테스트는
%   적어도 KDE, GNOME, Ubuntu 20.04.3-LTS의 Ubuntu 데스크톱에서 대체로 잘
%   동작함을 보여 주지만, 타임스탬프가 비디오 재생 기간 하나만큼 어긋나는
%   예외적인 경우가 있을 수 있습니다. 측정 장비의 한계 때문에 정말 그런 일이
%   일어날 수 있는지는 알 수 없습니다. 또한 성능은 디스플레이 비디오 재생률의
%   절반을 최대 프레임률로 제한됩니다. 예를 들어 일반 60 Hz 디스플레이에서는
%   30 fps를 넘길 수 없습니다!
%
%   Gnome 또는 Ubuntu 데스크톱 GUI(Gnome "Mutter" X11 컴포지터와 창 관리자를
%   쓰는 모든 GUI)를 쓴다면 다음 명령 setenv('PSYCH_EXPERIMENTAL_NETWMTS',
%   '1')을 시도하여 타이밍을 신뢰할 수 있고 믿을 만하게 만드는 매우 실험적인
%   모드를 선택할 수 있습니다. 다만 프레임률이 줄어들 수 있습니다. 추가
%   단점으로 현재는 Screen('Flip')을 쓰는 단일 윈도우 사용만 동작하고, flip
%   이벤트, 비동기 flip, 프레임 순차 스테레오, VRR 같은 고급 기능은 더 이상
%   쓸 수 없습니다. 아직 공사 중입니다!
%
%   저는 AMD의 이런 한계를 없애고 Intel iGPU와 같은 훌륭한 성능과 신뢰성을
%   얻기 위해 Linux amdgpu 드라이버에 실험적 패치를 개발했지만, 현재 패치들은
%   임시방편적이고 현재 상태로 공식 Linux 커널에 받아들여지기 어렵습니다.
%   시간이 허락하면 제대로 통합하도록 노력하겠습니다. 그동안 이 패치들은 제
%   개발 기계에만 있고 Psychtoolbox 사용자에게 어떤 조건으로 제공할지 결정하지
%   못했습니다. 확실한 것은 이 작업에 시간과 돈이 많이 들어 무료로 제공되지
%   않는다는 점입니다.
%
%
% 동작해야 하는 조합(Intel iGPU + NVidia/AMD dGPU "Optimus/Enduro", 그리고
% AMD iGPU + AMD dGPU)에서 필요한 소프트웨어를 모두 업그레이드한 뒤, muxless
% PRIME 모드에는 다음 설정 단계가 필요합니다. 참고로 이 단계들은 위에서
% 설정을 설명한 NVidia 독점 그래픽 드라이버를 쓰는 Optimus에는 *해당하지
% 않습니다*.
%
% 1. "XOrgConfCreator" 스크립트를 실행하여 적절한 XOrg 설정 파일을 만들고,
%    "XOrgConfSelector"로 그 설정 파일로 전환한 뒤 로그아웃하고 다시
%    로그인합니다.
%
% 2. Matlab 또는 Octave가 Psychtoolbox 렌더링에 dGPU를 쓰도록 알려 줍니다.
%
%    - 첫 Screen() 명령을 호출하기 전에 setenv('DRI_PRIME','1'); 명령을
%      사용하거나, 예를 들어 Matlab의 startup.m 스크립트나 Octave의
%      ~/.octaverc 시작 스크립트에 추가합니다.
%
%    - 또는 Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/_.drirc 파일을
%      ~/.drirc로 복사한 뒤 하드웨어에 맞게 수정하여 Octave나 Matlab의
%      렌더링에 항상 dGPU를 선택하게 합니다. 파일 자체에 수정 지침이 들어
%      있습니다. 그 파일의 <device> ... <\device> 섹션은 기계의 모든
%      사용자에게 적용해야 하면 전역 /etc/drirc 파일에 포함할 수도 있습니다.
%
% 3. 선택적으로 핸드셰이크와 동기화가 실제로 동작하는지 확인합니다.
%    Psychtoolbox가 타이밍이나 타임스탬핑 관련 오류나 경고, 하이브리드 그래픽
%    문제에 관한 다른 경고를 보고하면 안 됩니다. PerceptualVBLSyncTest나
%    VBLSyncTest 같은 일반적인 테스트가 올바르게 동작해야 합니다. 모든 데모는
%    시각적 아티팩트나 티어링 아티팩트 없이 표시되어야 합니다.
%
%    추가로 Psychtoolbox/PsychHardware/ 폴더의 Linux ftrace 스크립트
%    i915_optimus_trace.sh를 사용할 수 있습니다. 사용법은 스크립트 안에
%    있습니다. Psychtoolbox 자극 스크립트가 도는 동안 이를 실행하면 적절한
%    타이밍에 관련된 함수의 타이밍을 측정합니다. 20초 뒤 출력에는 함수
%    "reservation_object_wait_timeout_rcu"가 상당한 시간, 예를 들어 수천
%    마이크로초(usecs)를 쓰는 모습이 나타날 것입니다.
%
%    3)               |  intel_mmio_flip_work_func [i915]() {
%    3) # 3060.318 us |    reservation_object_wait_timeout_rcu();
%    3) # 3070.039 us |  }
%
%    여기서 iGPU는 dGPU가 자기 몫의 작업을 마칠 때까지 3060.318 usecs를
%    기다렸습니다. 이는 단순한 시각 자극에 현실적인 대기 시간이지만, 더
%    까다로운 자극이나 느린 GPU에서는 숫자가 쉽게 9msec를 넘을 수도 있습니다.
%    단일 GPU 노트북과 비교했을 때 잠재적인 성능 손실이나 추가 지연을 어느
%    정도 가늠해 보라는 예시일 뿐입니다.
%
% [1] iGPU는 내장 노트북 평면 패널에 고정 배선되고 dGPU는 외부 비디오 출력
%     일부에 고정 배선된 muxless 노트북 모델도 있습니다. 이런 모델에서는 시각
%     자극용으로 듀얼 X-Screen을 설정한 뒤, iGPU가 내장 패널의 X-Screen 0을
%     구동하고 dGPU가 외부 비디오 출력의 X-Screen 1을 구동하게 할 수
%     있습니다.
%
%     이 방법은 그렇지 않으면 동작하지 않을 하이브리드 그래픽 노트북, 예를
%     들어 듀얼 NVidia 또는 듀얼 AMD 노트북에서도 높은 성능과 타이밍
%     정밀도로 동작할 것입니다. 이런 구성에는 위에서 언급한 설정 단계가
%     하나도 필요 없습니다. 대신 XOrgConfCreator로 듀얼 X-Screen 구성을 만든
%     다음, 생성된 설정 파일을 수동으로 수정해야 합니다. XOrgConfCreator는
%     아직 이런 듀얼 GPU 구성을 자동으로 처리하지 못하기 때문입니다. 그런
%     노트북이 있다면 Psychtoolbox 사용자 포럼에서 도움을 요청하십시오. 이런
%     구성(Intel iGPU + AMD dGPU)을 처리하는 xorg.conf 예제 파일 하나는
%     Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/ 폴더의
%     xorg.conf_SeparateScreensDualGPUIntelAndAMD 이름으로 있습니다. 다만 주어진
%     노트북에 맞게, 특히 하드웨어에 맞게 "BusID" 매개변수를 조정하는 사용자
%     수정이 필요합니다.
%
%     그런 노트북의 또 다른 X-Config 예제 파일은 Intel HD-530 Skylake iGPU +
%     NVidia GeForce 1060M Pascal dGPU가 들어간 2016년 Razer Blade 게임용
%     노트북용입니다. 이 노트북은 Intel iGPU가 노트북 패널과 USB-C 출력에
%     고정 배선되고 NVidia dGPU는 HDMI 출력에 고정 배선되어 있습니다.
%     Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/ 폴더의 파일 이름은
%     xorg.conf_RazerBlade-2-XScreens-intel+nouveau입니다.
%
%     Razer Blade 2016용 또 다른 X-Config 예제 파일은 다음과 같습니다...
%     xorg.conf_RazerBlade-2-XScreens-NVidiaProprietary_iGPUPrime+dGPUHDMInative.conf
%     ... 이 파일은 nouveau 오픈 소스 드라이버 대신 NVidia 독점 드라이버와
%     함께 쓰기 위한 것입니다. NVidia GPU로 두 개의 별도 X-Screen 0과 1을
%     구동합니다. X-Screen 0은 Optimus PRIME 출력을 통해 구동되며 Intel HD
%     530 iGPU로 노트북 평면 패널이나 USB-C 비디오 출력에 표시하지만, 시각
%     자극 타이밍이 중요하면 둘 다 동시에는 표시하지 않습니다. X-Screen 1은
%     NVidia dGPU에 연결된 HDMI 출력을 통해 직접 구동됩니다.
%
%     참고: 이 파일들을 /etc/X11/xorg.conf.d/ 폴더로 복사하려면 이름이 .conf
%     접미사로 끝나도록 바꿔야 합니다. 그렇지 않으면 실제로 사용되지 않습니다!
