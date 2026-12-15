% VRRSupport - 가변 재생률(VRR) 디스플레이를 설정하고 사용하는 방법.
%
% 이 글은 가변 재생률 디스플레이(VRR 디스플레이, DisplayPort Adaptive Sync
% 디스플레이, HDMI VRR 디스플레이, FreeSync 디스플레이, G-Sync 디스플레이라고도
% 함)를 활용하여 시각 자극 제시의 타이밍 세분도를 디스플레이의 비디오 재생률이
% 허용하는 것보다 더 작은 시간 단위까지 높이는 방법을 설명합니다. 예를 들어
% 재생 기간이 1/60초 또는 16.666msec인 60 Hz 디스플레이가 그렇습니다.
%
% 일반 고정 재생률 디스플레이는 비디오 재생 주기 사이의 프레임 경계에서만 새
% 자극 이미지의 제시를 시작할 수 있습니다. 예를 들어 60 Hz 디스플레이에서는
% 16.666msec의 정수배에서만 시작할 수 있습니다. Screen('Flip', window, when);에서
% 요청한 자극 제시 시점 'when'을 지정하면, 자극 이미지는 'when' 이후 첫 번째
% 비디오 재생 주기의 시작 시점 't'까지, 즉 t가 16.666msec의 배수인
% t >= 'when'인 시점까지 나타나지 않습니다. 따라서 자극 간 간격이나 자극 제시
% 기간은 16.666msec의 배수로 제한됩니다. 이에 따라 동적 애니메이션은 비디오
% 재생률의 정수 약수인 프레임률(fps)에서만 실행할 수 있습니다. 예를 들어
% 60 Hz 디스플레이에서는 60 fps, 30 fps, 20 fps, 15 fps, 12.5 fps, 10 fps, ...
%
% 대략적인 개요는 다음을 참고하십시오.
%
% https://en.wikipedia.org/wiki/Variable_refresh_rate
% https://en.wikipedia.org/wiki/FreeSync
% https://en.wikipedia.org/wiki/Nvidia_G-Sync
%
% 운영 체제, 그래픽 카드, 비디오 케이블, 디스플레이 장치가 모두 VRR을 지원하면
% Psychtoolbox 기능을 활성화하여 자극 간 간격(ISI)을 연속적으로 설정할 수
% 있으며, 시스템은 사용자의 지정에 최대한 맞추려고 시도합니다. 다만 자극 제시
% 기간/ISI의 최솟값은 디스플레이의 비디오 재생 주기만큼이며, 60 Hz
% 디스플레이에서는 16.666msec입니다. 그러나 16.666msec 이상에서는 ISI나 자극
% 제시 기간을 밀리초 정밀도로 지정할 수 있고, 시스템은 요청한 'when' 시점의
% 제시 시작에 가깝게 맞추려고 노력합니다.
%
% 이로써 더 넓은 값 범위에서 가변 ISI와 자극 제시 기간을 쓸 수 있고, 60 Hz
% 이하이면서 30, 20, 15, 12.5 ... fps 수열에 묶이지 않는 애니메이션 프레임률을
% 선택할 수 있습니다. 예를 들어 38.4 fps, 42.2 fps 등을 고를 수 있습니다.
%
% 여기까지는 이론입니다. 실제로는 항상 그렇게 아름답지만은 않습니다.
%
% 하지만 순서대로 먼저 설명하겠습니다.
%
% 하드웨어와 소프트웨어를 제대로 구성한 시스템에서는, 불투명하고 투명하지
% 않으며 다른 창에 가려지지 않은, 테두리 없는 최상위 전체 화면 온스크린
% 윈도우를 열기 전에 새로운 PsychImaging 작업으로 이 세밀한 타이밍 모드를
% 요청할 수 있습니다.
%
% PsychImaging('PrepareConfiguration');
% PsychImaging('AddTask', 'General', 'UseFineGrainedTiming');
% win = PsychImaging('OpenWindow', screenNumber, ...);
%
% 하드웨어와 소프트웨어가 세밀한 타이밍 모드(이제부터 VRR이라 함)를 지원하면,
% 연 전체 화면 윈도우가 VRR 모드로 제시되며 vbl = Screen('Flip', win, when);
% 은 flip의 'when'이 이전 Flip 시점에서 비디오 재생 기간 한 번보다 더 멀리
% 떨어져 있을 때(즉 when >= vbl + videorefreshduration) 'when'을 최대한 가깝게
% 맞추려고 시도합니다. 재생 기간 한 번보다 짧은 'when'을 요청하면 시스템은
% 예전처럼 동작하여 비디오 재생 기간 한 번 뒤에 flip합니다. 이 메커니즘이
% 얼마나 잘 동작하는지는 운영 체제, 그래픽 카드, 디스플레이 드라이버,
% 디스플레이 장치에 크게 의존합니다.
%
%
% 운영 체제 요구 사항:
%
% 현재 Linux만 지원합니다. Ubuntu 20.04-LTS와 이후 버전의 Ubuntu Linux에서
% 테스트했습니다.
%
% 하드웨어 요구 사항:
%
% 이상적으로는 최신 "FreeSync 지원" AMD 그래픽 카드(GPU)가 좋습니다. Sea
% Islands GPU 제품군(Graphics Core Next 2세대, cf.
% https://en.wikipedia.org/wiki/Graphics_Core_Next#second)은 약간의 수동 추가
% 설정 뒤에 동작할 것입니다. Volcanic Islands 또는 Polaris 계열 GPU(Graphics
% Core Next 3세대, cf.
% https://en.wikipedia.org/wiki/Graphics_Core_Next#third)은 플러그 앤 플레이로
% 동작할 것입니다. AMD Vega 계열 또는 이후 GPU(Graphics Core Next 5세대, cf.
% https://en.wikipedia.org/wiki/Graphics_Core_Next#fifth)는 많은 경우 VRR
% 모드의 안정성과 정밀도를 높여 주므로 이 기능을 많이 쓸 생각이라면
% 권장합니다. 실제 테스트에서 가장 좋은 결과는 AMD RavenRidge 통합 GPU(최신
% AMD Ryzen 프로세서에 들어 있는 그래픽)에서 얻었습니다. 그런 Ryzen 통합
% 그래픽이나 AMD Navi 개별 GPU를 강력히 권장합니다.
%
% AMD의 이런 "FreeSync" GPU는 현재 DisplayPort 케이블로 연결한 "FreeSync" 또는
% "FreeSync-2" 또는 "FreeSync-2 HDR" 인증 디스플레이와 조합해야 합니다.
% 품질이 더 좋은 FreeSync-2 인증 디스플레이가 바람직하며, "AMD FreeSync-2"
% 인증을 받으면서 동시에 "NVidia G-Sync compatible" 인증도 받은 디스플레이는
% 최고 품질을 제공할 것입니다. 재생률 범위(VRR 범위)가 30 Hz - 120 Hz(또는 그
% 이상)로 넓은 디스플레이를 권장합니다. VRR 디스플레이의 한 가지 문제는 ISI를
% 너무 넓은 범위에서 너무 빠르게 바꾸면 깜박일 수 있다는 점입니다. 품질이 더
% 좋은 디스플레이(아마 구매 가격과 비례할 것임)는 깜박임이 더 적을 것입니다.
% AMD와 NVidia는 모두 일정 기준(예: 적은 깜박임)을 충족하는 디스플레이를
% 테스트하고 인증하는 시험실을 운영하며, FreeSync2 / FreeSync2 HDR은
% FreeSync보다 더 엄격한 기준을 따라야 하고, FreeSync2 인증과 G-Sync 호환을
% 동시에 받은 디스플레이는 AMD와 NVidia 양쪽의 가장 엄격한 테스트를 통과한
% 것입니다.
%
% XDC 2019에서 AMD가 Linux의 VRR / FreeSync에 관해 한 흥미로운 기술 발표:
%
% https://www.youtube.com/watch?v=ajBf_b4Aw98
%
% Blurbusters의 FreeSync 모니터 목록:
% https://www.blurbusters.com/freesync/list-of-freesync-monitors
%
% AMD만큼 잘 동작할 것으로 기대할 수는 없지만 동작할 수도 있는 또 다른
% 선택지는 NVidia G-Sync 지원 그래픽 카드, 즉 Kepler GPU 제품군 또는 이후
% 카드(GeForce GTX 650 Ti Boost GPU 이상)와 NVidia G-Sync 지원 모니터의
% 조합, 또는 Pascal GPU 제품군 카드(GeForce GTX 1000 시리즈) 이상과
% "G-Sync compatible" 모니터(예: 일부 FreeSync2 모니터 모델)의 조합입니다.
%
% Blurbusters의 G-Sync 모니터 목록:
% https://www.blurbusters.com/gsync/list-of-gsync-monitors
%
% 현재 "FreeSync와 G-Sync 모두 호환"인 모니터는 AMD와 NVidia GPU 양쪽에서 잘
% 동작할 것입니다. 다만 G-Sync 모니터는 NVidia GPU에서만 동작합니다. 따라서
% "FreeSync2와 G-Sync 호환" 모니터가 그래픽 카드 선택의 자유를 제약하지 않는
% 훨씬 나은 장기 선택입니다.
%
% Tigerlake 이후 Intel 통합 그래픽 칩("Intel Xe graphics" 이상)이나 향후 Intel
% 개별 그래픽 카드도 Linux 5.12 이상을 쓰면 DisplayPort를 통한 VRR을 지원할
% 것입니다. 하지만 적합한 하드웨어가 없어 실제로는 아직 테스트하지 못했습니다.
%
% 운영 체제로는 현재 Ubuntu Linux 20.04.3 LTS 이상 또는 호환 배포판을
% 권장합니다.
%
% 설정:
% ------
%
% XOrgConfCreator 스크립트를 실행하고, "advanced features" 질문에 (y)es로
% 답하고, VRR 지원 질문에 (y)es로 답하고, 나머지 질문은 원하는 대로 답한 뒤
% 스크립트를 마쳐 새 설정 파일을 저장하십시오. 그런 다음 XOrgConfSelector를
% 실행하여 앞으로의 작업 세션에 쓸 새 설정으로 그 파일을 선택하고, 로그아웃
% 후 다시 로그인하거나(원하면 재부팅) 새 설정을 활성화하십시오.
%
% NVidia GPU(권장하지 않음! 동작할 수도 있고 아닐 수도 있음)의 경우 최신
% NVidia 독점 그래픽 및 디스플레이 드라이버를 설치하고, G-Sync 모니터를 정확히
% 하나만 연결한 X-Screen을 쓰고, nvidia-settings GUI 앱으로 필요할 때
% "G-Sync" 모드를 켜고 일반 고정 재생률 제시를 다시 쓰고 싶을 때 "G-Sync"
% 모드를 꺼야 합니다. Psychtoolbox는 2019년 12월에 NVidia GeForce GTX 1070 +
% "435 시리즈" 드라이버로 가볍게 테스트했으며, 그 이후 상황은 바뀌었을 수
% 있습니다.
%
% 하드웨어와 OS를 그에 맞게 설정한 뒤에는 앞서 언급한 'UseFineGrainedTiming'
% PsychImaging 명령을 스크립트에 추가하여 세밀한 타이밍이나 제어 가능한
% 프레임률을 위해 VRR을 활용할 수 있습니다. AMD 또는 Intel 하드웨어에서는
% Psychtoolbox Screen() 명령이 VRR 동작을 막을 수 있는 문제를 진단하고
% 해결하도록 도와주며, 빠진 필수 설정 단계를 짚어 줍니다. NVidia 하드웨어에서는
% Screen()이 대체로 잘 설정되고 활성화되어 있기를 바라면서 동작하고, 잘못
% 설정되면 "흥미로운" 방식으로 실패하거나 오작동할 뿐입니다.
%
% VRR 모드를 시험하고 연습하는 예제 스크립트는 VRRTest.m에서 볼 수 있습니다.
%
% 2019년 12월 4일부터 Psychtoolbox 3.0.16은 매우 기본적인 VRR 지원을
% 제공했습니다. 디스플레이의 지원 VRR 범위 안(예: 30 - 144 Hz, 또는 48 - 144
% Hz 등)에 드는 애니메이션 프레임률을 고르거나, 그 프레임률에 해당하는 범위
% 안의 자극 간 간격을 고르면(예: 30 - 144 Hz 디스플레이에서 6.9444msec에서
% 33.333msec) 상당히 잘 동작합니다. 디스플레이 최솟값보다 낮은
% 프레임률(예: 30 fps 미만)이나 30 Hz 디스플레이에서 33.333msec를 넘는 ISI는
% 타이밍이 매우 불안정하고 예측하기 어려워질 수 있습니다! 프레임률을 부드럽게
% 바꾸거나 ISI를 작게 점진적으로 바꾸면 빠르게 바꾸는 것보다 더 안정적인
% 결과를 얻을 수 있습니다.
%
% 2019년 12월 18일부터 Psychtoolbox 3.0.16은 개선된 VRR 지원을 제공합니다.
% 더 정교한 스케줄러가 더 넓은 프레임률과 ISI 범위에서 더 안정적이고 정밀한
% 결과를 냅니다. 새 스케줄링 방식 "OwnScheduled"와 옛 방식 "Simple"은
% "help PsychImaging"을 참고하십시오. 테스트 결과 AMD FreeSync GPU에서
% 상당히 좋은 안정성과 정밀도를 보였습니다. NVidia G-Sync도 어느 정도
% 개선되었지만 예상대로 AMD보다 덜 안정적입니다.
%
% 이들은 현재의 운영 체제와 하드웨어 한계입니다. 향후 버전의 Psychtoolbox,
% 특히 향후 Linux 운영 체제와 결합하면 최신 AMD 그래픽 카드에서 훨씬 개선된
% 지원과 안정성을 제공할 것으로 기대합니다. 최상의 결과를 얻으려면 Ryzen 통합
% 프로세서 그래픽이나 Navi 개별 GPU 및 이후 모델을 권장하며, Vega도 잘 동작할
% 수 있지만 아직 테스트하지 않았고, Intel 그래픽 칩도 가능성이 있으며, NVidia
% 하드웨어는 가능성이 훨씬 낮습니다. 다만 시간이 지나야 알 수 있습니다.
% 계속 지켜봐 주십시오...
%
