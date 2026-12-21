% OpenXR - Psychtoolbox OpenXR 지원을 설정하고 사용하는 방법.
%
% Psychtoolbox 버전 3.0.19부터 Psychtoolbox는 가상 현실(VR), 증강 현실(AR) 및/또는 혼합 현실(MR) 애플리케이션을
% 구현하기 위한 현대적인 Khronos 개방형·크로스 플랫폼·크로스 벤더·크로스 디바이스 OpenXR API를 지원하며, 이를
% 포괄하는 용어인 확장 현실(XR)에서 OpenXR이라는 이름이 붙었습니다. 참고: https://www.khronos.org/openxr
%
% 사용자 스크립트에서 별도로 지정하지 않는 한, 이제 PsychVRHMD('AutoSetupHMD') 함수는 VR 애플리케이션을 실행하기 위해
% 시스템에 설치된 OpenXR 런타임을 사용하려고 시도하며, MS-Windows의 최신 Oculus 장치용 PsychOculusVR1,
% Linux/X11 및 MS-Windows의 Oculus Rift DK-1/DK-2용 PsychOculusVR, 또는 Linux/X11의
% PsychOpenHMDVR 같은 구형 레거시 드라이버로 대체합니다. 이 드라이버는 상당히 하위 호환되도록 설계되었으므로 대부분의 스크립트는
% 수정 없이 "플러그 앤 플레이" 방식으로 계속 작동해야 합니다.
%
% 현재 릴리스에서는 VR 헤드 마운티드 디스플레이(VR-HMD)를 사용하는 VR 가상 현실 애플리케이션의 XR 하위 집합과, 다음의 최소
% OpenXR 1.0 확장 기능 집합을 제공하는 OpenXR 1.0 호환 런타임이 지원하는 VR 입력 장치를 지원합니다:
%
% - 공통: XR_KHR_opengl_enable, XR_EXT_debug_utils,
%   XR_KHR_composition_layer_depth.
% - 추가로 MS-Windows: XR_KHR_WIN32_convert_performance_counter_time.
% - 추가로 Linux/Unix: XR_KHR_convert_timespec_time.
% - 선택 사항이지만 없이는 테스트되지 않음: XR_FB_display_refresh_rate.
% - 입력 컨트롤러 지원 개선을 위한 선택 사항: XR_EXT_hp_mixed_reality_controller,
%   XR_HTC_vive_cosmos_controller_interaction,
%   XR_HTC_vive_focus3_controller_interaction, XR_KHR_binding_modification,
%   XR_EXT_dpad_binding.
% - 기본 시선 추적을 위한 선택 사항: XR_EXT_eye_gaze_interaction.
%
% VR HMD에 내장된 시선 추적기가 있는 경우, OpenXR 드라이버는 이러한 하드웨어를 사용하여 시선을 추적하고 보고할 수도 있습니다.
% 기본적인 시선 추적은 선택적인 OpenXR XR_EXT_eye_gaze_interaction 확장 기능을 지원하는 모든 HMD 및
% OpenXR 런타임에서 작동해야 합니다. 이를 통해 "사이클롭스 아이(cyclops eye)" 시선 벡터와 2D 시선 위치를 보고할 수
% 있으며, 이는 양안 시선 추적기의 개별 시선 측정값으로 합성되거나 단안 시선 추적기의 단일 측정값으로부터 얻을 수 있습니다. 또한
% MS-Windows에서만, 특정 HTC HMD에서만, 적합한 HMD에서 HTC의 SRAnipal 시선 추적기 런타임을 통해 더 고급 시선
% 추적이 지원됩니다. 예: "HTC Vive Pro Eye". 이를 통해 양안 시선 보고, 눈 벌림(eye opening) 보고, 추정 동공 직경 보고가 추가로
% 가능해집니다. 일부 데모는 시선 추적을 지원하고 시연합니다. 예를 들어 GazeContingentDemo.m은 2D 단안 자극의 시선 연동
% 조작을, VRHMDDemo.m은 단안 또는 양안 자극에 대한 2D 추적 및 시선 시각화를 보여줍니다. VRInputStuffTest.m은
% 3D VR 스테레오 장면에 대한 시선 추적을 보여주며, 2D 시선 위치와 3D 시선 광선을 모두 표시합니다.
% VREyetrackingTest.m은 단안 또는 양안으로 제시된 2D 또는 3D 자극의 2D 시선 추적에 대한 다양한 측면을 테스트하고
% 평가할 수 있게 해줍니다.
%
% 지금까지 PTB 3.0.19.5/3.0.19.6 릴리스에서 성공적으로 테스트된 것은 다음과 같습니다:
%
% - Linux/X11용 오픈 소스 Monado(XR) 런타임 버전 21.0.0으로, Ubuntu 22.04-LTS 이상에 포함되어
%   제공되거나, Ubuntu 20.04-LTS용 서드파티 PPA로, 또는 Debian GNU/Linux
%   12/unstable/testing의 일부로 제공됩니다. Monado에 대한 자세한 내용은 다음 링크를 참조하세요:
%
%   https://monado.freedesktop.org
%
%   지금까지 Ubuntu 20.04.6-LTS 및 22.04-LTS에서 AMD 및 NVidia GPU로 테스트되었습니다.
%
% - Linux(Ubuntu 20.04.6-LTS 및 22.04.3-LTS)에서의 독점 Valve SteamVR 런타임 버전 1.24.7 및
%   1.25.7, 그리고 Microsoft Windows 10 21H2 - 22H2에서의 SteamVR 1.25.7 및 2.0.
%
% - Microsoft Windows 10 21H2 - 22H2에서의 독점 OculusVR 런타임 버전 1.81.0.
%
% 지금까지의 테스트는 OculusVR Oculus Rift CV-1 HMD와 2개의 Oculus 추적 카메라, 2개의 Oculus 터치
% 컨트롤러, Oculus 리모컨, 그리고 Microsoft XBox 360 게임패드 컨트롤러를 사용하여 수행되었습니다. 또한 Monado 및
% SteamVR에서 HTC Vive Pro Eye와 그 두 개의 "Vive Wand" 컨트롤러로 테스트가 수행되었으며, 이는 2개의 Vive
% 라이트하우스 이미터 스테이션을 갖춘 Valve 라이트하우스 버전 2 시스템으로 추적되었습니다.
%
% 시선 추적은 Windows 10 22H2, SteamVR 1.25.6, SteamVR 2.0, HTC SRAnipal SDK 1.3.6.8,
% Octave 7.3, Matlab R2022b 및 R2023b에서 HTC Vive Pro Eye VR 헤드셋을 사용하여 테스트되었습니다.
% OpenXR의 "cyclops" 시선 추적과 눈 뜨기 및 동공 직경 보고를 포함한 양안 시선 추적 모두 잘 작동했습니다.
%
% 현재 OpenXR 사양의 한계는 신뢰성 있고 견고하며 정확하고 정밀한 시각 자극 제시 타임스탬프를 위한 수단을 제공하지
% 않는다는 점입니다. 우리는 Linux에서 오픈 소스 MonadoXR 런타임을 위한 신뢰할 수 있고 믿을 수 있는 타임스탬프의 미래 해결책을
% 연구하고 있으며 가까운 시일 내에 해결책을 찾기를 희망하니 지켜봐 주시기 바랍니다. 현재로서는 Psychoolbox 3.0.19.6 기준으로
% Linux의 AMD 또는 Intel GPU에서 Monado의 수정된 버전과 Mesa의 수정된 버전에서만 작동하는 해킹이 있습니다. 이
% 해킹에는 여러 가지 제한이 있으며 성능에 영향을 미칩니다. 또한 설정이 그리 간단하지 않아 플러그 앤 플레이 방식이 아닙니다. 지침은
% 'help PsychOpenXR'의 Monado 메트릭 해킹에 관한 섹션을 참조하세요.
%
% 또한 테스트 결과 2023년 12월 기준으로 테스트된 모든 독점 OpenXR 런타임, 즉 OculusVR과 SteamVR 모두 OpenXR
% 사양의 자극 타이밍 요구 사항을 위반하는 것으로 나타났습니다. 유일한 예외는 Linux용 오픈 소스 Monado(XR) 런타임이었습니다.
%
% MS-Windows의 구형 OculusVR 런타임에도 같은 한계가 적용됩니다. 따라서 드라이버는 타임스탬프 기록이나 타이밍이 필요한 것을
% 감지하거나, PsychVRHMD('AutoSetupHMD') 또는 PsychVRHMD('SetupRenderingParameters')에 새
% 'basicRequirements' 키워드를 지정하여 그 필요성을 밝힌 경우(예: 타임스탬프용 'TimestampingSupport', 발생
% 시점 타이밍용 'TimingSupport') 다중 스레드 작동 모드로 전환하여 최소한 대략적으로나마 올바른 타임스탬프를 얻으려 합니다. 다중
% 스레드로의 전환은 성능을 다소 소모하고 추가 지연 시간을 초래할 수 있습니다. MS-Windows에서 SteamVR의 경우에는 일부 상황에서
% 버그와 멈춤을 유발할 수도 있습니다. 따라서 'NoTimestampingSupport', 'NoTimingSupport' 또는
% 'ForbidMultiThreading' 같은 추가 키워드를 통해 스크립트가 정밀한 타이밍이나 타임스탬프 기록이 필요 없음을 명시하거나 다중
% 스레드를 사용하지 않기를 원한다는 점을 지정할 수 있습니다.
%
% 테스트 결과 MonadoXR이 가장 안정적이고 버그가 적은 런타임인 반면, OculusVR과 SteamVR은 여러 가지 다른 심각한 버그를
% 드러냈습니다. 드라이버는 이런 런타임의 알려진 버그를 우회하려고 시도하며, 때로는 성능에 영향을 주는 다중 스레드를 사용하기도 합니다.
% 따라서 위에 언급된 것 외에도, 특정 스크립트와 패러다임에 맞춰 품질/안정성과 성능 간의 이러한 상충 관계를 조정할 수 있는 여러 새
% 키워드가 있습니다.
%
% 'help PsychVRHMD'는 'AutoSetupHMD' 섹션에서 이러한 새 키워드를 나열하며, 'help PsychOpenXR'은
% 때때로 더 자세한 정보를 제공합니다.
%
% 다른 대부분의 기능이나 성능, 품질을 희생하더라도 정밀한 타이밍이 반드시 필요한 경우에는 다른 타이밍/타임스탬프 키워드와 함께
% 'TimingPrecisionIsCritical' 키워드도 지정할 수 있습니다. 이 키워드는 가능한 가장 높은 타이밍 정밀도/안정성을
% 제공하는 드라이버를 강제로 선택하게 합니다. 현재로서는 이는 Linux/X11과 MS-Windows용 구형 Oculus v0.5 런타임의
% PsychOculusVR 드라이버를 탐색하는 것을 뜻하며, 원래의 Oculus Rift 개발자 키트 DK-1과 DK-2에만 사용할 수
% 있습니다. 그다음에는 타이밍이 개선된 MonadoXR 구현이 존재하는 경우 그 구현으로 대체되고, 마지막 수단으로 표준 OpenXR로
% 되돌아가게 되는데, 이 경우 타임스탬프는 전혀 안정적이지도 신뢰할 수 없습니다!
%
%
% 기본 설정:
% ============
%
% MS-Windows:
% -----------
%
% - Oculus: Oculus HMD를 구입해 설정했다면 OculusVR-1 OpenXR 런타임이 이미 설치 및 설정되어 있을 것이며,
%   Rift DK1/DK2/CV1/S와 새로운 Meta Quest 장치 및 관련 컨트롤러 같은 최신 Oculus 장치에서 별다른 작업 없이
%   바로 작동할 것입니다.
%
% - SteamVR: 설정 지침을 따랐다면 SteamVR이 지원하는 HMD에도 마찬가지일 것입니다. 예를 들어 Valve Index HMD나
%   초기 HTC Vive HMD(Vive Pro, Vive Pro Eye 포함)가 그렇습니다. (W)indows(M)ixed(R)eality WMR-HMD를
%   선택했다면, 해당 HMD를 위한 OpenXR 런타임으로 SteamVR을 설치하고 설정해야 합니다. Microsoft Windows에
%   내장된 WMR OpenXR 런타임은 OpenGL 상호운용성을 지원하지 않으므로, Psychtoolbox OpenGL 렌더링과 WMR의
%   Direct3D 전용 렌더링 사이에서 중개자이자 변환기 역할을 할 SteamVR이 필요합니다.
%
%   HTC HMD에서 SRAnipal을 통한 양안 시선 추적을 시선 추적기와 함께 사용하려면, 다음 URL에서 유용한 설정 및 시작 안내를
%   제공할 수 있습니다:
%
%   - HTC 공식 가이드:
%     https://developer.vive.com/resources/openxr/openxr-pcvr/tutorials/how-use-sr_runtime
%   - 어떤 열정적인 자원봉사자가 아주 잘 만들어 놓은 훨씬 더 상세한 웹페이지:
%     https://github.com/corycorvus/Eye-Tracking-Wiki
%
% - HTC의 최신 기기용 OpenXR 런타임이나, Varjo 같은 다른 업체가 자사 기기용으로 제공하는 런타임도 있습니다.
%
% Linux/X11:
% ----------
%
% - MonadoXR은 Ubuntu 22.04-LTS 및 이후 버전, Debian GNU/Linux 11 및 이후 버전, 그리고 아마 다른
%   배포판에서도 'sudo apt install monado'를 통해 제공됩니다. Ubuntu 20.04-LTS용 서드파티 PPA로도
%   제공되지만, 현재는 최소한 Ubuntu 22.04-LTS 이상을 사용할 것을 권장합니다. 일부 HMD, 예를 들어 Oculus Rift
%   CV-1의 경우 OpenHMD도 필요하며, OpenHMD에 대해 소스에서 Monado를 빌드해야 할 수도 있습니다. 네이티브로 지원되는
%   장치와 추가로 OpenHMD가 필요하거나 설치된 libOpenHMD에 대해 소스 코드에서 Monado를 빌드해야 할 수 있는 장치에
%   대해서는 Monado 웹사이트의 "supported hardware" 섹션을 참조하세요. HTC Vive 장치는 Monado에서 기본적인
%   3 자유도 방향 추적을 지원하지만, 완전한 6 자유도 추적을 위해서는 현재 더 뛰어난 외부 추적 라이브러리인 libsurvive를
%   설치하고 libsurvive에 대해 소스에서 Monado를 컴파일해야 합니다.
%
% - SteamVR을 설치하면 SteamVR에서 지원되는 HMD를 사용할 수 있습니다. 예: HTC Vive, Valve Index,
%   Oculus Rift. SteamVR을 설치한 후 설정 지침을 따르세요. Oculus 장치를 사용하려면 Linux에서 MonadoXR을
%   SteamVR 드라이버 플러그인으로 사용해야 합니다(설정 지침은 https://monado.freedesktop.org/steamvr.html 참고).
%   'Monoscopic' 또는 'Stereoscopic' 2D 모드로 표시할 때는 최소한 Oculus Rift가
%   있는 Linux에서 비동기 재투영(asynchronous reprojection)을 비활성화하는 것이 유리한 것으로 나타났습니다. 이는
%   지터와 추적 노이즈를 줄여 주기 때문입니다. HTC Vive 장치는 SteamVR과 함께 사용할 때 추가 외부 Monado 플러그인이
%   필요하지 않습니다.
%
% macOS:
% ------
%
% Apple의 iToys 운영 체제에는 OpenXR(또는 Psychtoolbox에서 지원되는 다른) 가상 현실 런타임이 존재하지 않습니다.
%
