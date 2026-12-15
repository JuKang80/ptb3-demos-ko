% BeampositionQueries -- 용도와 잘못될 수 있는 경우.
%
% GNU/Linux, MacOS-X, MS-Windows는 CRT 디스플레이의 주사 빔이 현재 갱신하는
% 주사선, 또는 비디오 프로젝터나 평면 패널 디스플레이에서 이에 해당하는
% 메커니즘이 갱신하는 주사선을 조회할 수 있게 하는 메커니즘을 제공합니다.
% 이를 "beamposition"이라 합니다.
%
% Psychtoolbox는 이 메커니즘을 두 가지 목적으로 사용합니다.
%
% 1. 모니터 재생 주기의 독립적인 측정: Psychtoolbox는 Screen('OpenWindow')
% 도중에 측정 루프를 실행하여 모니터 재생 주기를 측정합니다. 새 디스플레이
% 재생 주기가 시작되어 beamposition이 0으로 초기화될 때마다 타임스탬프를
% 기록합니다. 연속한 타임스탬프의 차이가 재생 기간의 표본이 됩니다. 연속한
% 50개 재생 주기의 표본을 평균 냅니다. VBL의 "길이"도 화면 높이(예: 1280 x
% 1024 픽셀 해상도에서 1024)와 50개 재생 주기 동안 관측한 최대 주사선 값의
% 차이로 계산합니다.
%
% 이 측정은 동기화 테스트 결과('help SyncTrouble' 참고)와 운영 체제가
% 제공하는 값을 교차 검증하여, 운영 체제가 MacOS-X와 Windows의 일부 평면
% 패널에서처럼 0 Hz 같은 잘못된 값을 보고하는 경우에도 동기화 테스트와
% 디스플레이 보정을 최대한 견고하게 유지하는 데 사용합니다.
%
% 2. Screen('Flip')에서 매우 정확하고 견고한 자극 제시 시점 타임스탬프.
%
% 정상 동작에서 Screen('Flip') 명령은 그래픽 하드웨어에 버퍼 교체 요청을
% 보낸 뒤, 운영 체제가 수직 귀선과 동기화된 버퍼 교체 완료를 신호할 때까지
% 실행을 멈춥니다. 그런 다음 고정밀 시스템 타임스탬프를 기록합니다. 어떤
% 운영 체제에나 존재하는 스케줄링 지터 때문에 Psychtoolbox 실행이 버퍼
% 교체 후 무작위로 수 밀리초 지연된 다음에야 재개되는 경우가 있으며, 이때
% 자극 제시 시점 타임스탬프는 실제 자극 제시 시점과 수 밀리초 차이로 어긋날
% 수 있습니다. 이는 바람직하지 않은 타이밍 노이즈이며, 특히 타임스탬프를
% 이후 자극의 제시 시점을 계산하는 데 쓰거나 Psychtoolbox 실행을 다른 자극
% 생성기나 획득 하드웨어와 동기화하는 데 쓸 때 문제가 됩니다.
%
% Microsoft Windows 2000 이후 버전에서는 Beamposition 타임스탬핑을 완전히
% 지원합니다.
%
% GNU/Linux에서는 비실시간 스케줄링 모드에서도 타이밍 정밀도가 다른 모든
% 운영 체제보다 훨씬 뛰어나며, 정상적인 작동 조건에서 타이밍 지터가
% 100마이크로초 미만입니다. 특별한 요구가 있으면 마이크로초 수준까지 타이밍을
% 개선하는 여러 방법이 있지만, 일부는 고급 프로그래밍 기술이 필요합니다.
% Psychtoolbox가 비교적 최신 AMD/ATI 또는 NVidia 그래픽 카드에서 실행되면
% beamposition 조회를 활용하여 타이밍 정밀도를 더 높입니다. Linux 시스템이
% NVidia("nouveau"), AMD/ATI("radeon"), Intel GPU용 오픈 소스 그래픽 드라이버를
% 사용하거나 다양한 임베디드 GPU(스마트폰과 태블릿, 임베디드 시스템 등)에서
% 실행되면, Linux 자체에 내장된 고정밀 타임스탬핑 기능은 Psychtoolbox
% beamposition 타임스탬핑보다 훨씬 더 견고하고 정밀합니다.
%
% MacOSX에서는 AMD와 NVidia 카드에 PsychtoolboxKernelDriver의 도움을 받아
% beamposition 조회로 타임스탬프 정확도를 높입니다("help
% PsychtoolboxKernelDriver" 참고). Intel 그래픽 카드에서는 beamposition
% 타임스탬핑이 기본적으로 동작하지 않습니다. vblank 타임스탬프에 기반한 대체
% 메커니즘은 Screen('Preference','VBLTimestampingmode', 1);로 활성화할 수
% 있습니다. 이 메커니즘은 OS/X 10.6에서 수용할 만한 신뢰성과 정밀도로
% 구현되어 있으며, beamposition 메커니즘이 오작동하거나 사용할 수 없을 때
% 사용합니다. 10.7 이후에서는 신뢰성이 다소 떨어지고 때로 불안정한 CoreVideo
% 타임스탬핑을 활성화할 수 있지만, 일부 구성에서는 응용 프로그램이
% 충돌하거나 잘못된 결과가 나올 위험이 있습니다. 최상의 결과를 얻으려면 항상
% PsychtoolboxKernelDriver를 설치하시길 강력히 권장합니다. MacOSX의 Intel 그래픽
% 카드는 문제가 있습니다. PsychtoolboxKernelDriver가 심각한 시스템 충돌을
% 일으킬 위험 없이 이를 처리하지 못하므로, 고정밀 시각 자극 제시 시점
% 타임스탬프나 타이밍이 필요하면 Intel 그래픽 카드를 사용하지 마십시오.
%
% beamposition 조회는 다음과 같이 사용합니다.
%
% 시스템 타임스탬프를 기록할 때 현재 래스터 빔 위치도 함께 조회합니다.
% 디스플레이의 알려진 높이(주사선 단위, VBL 높이 포함)와 디스플레이의 알려진
% 재생 주기로부터 현재 빔 위치를 "VBL 시작 이후 경과 시간 == 이중 버퍼 교체
% 이후 경과 시간"으로 변환할 수 있습니다. 이 경과 시간 값을 시스템 타임스탬프에서
% 빼면 보정된 타임스탬프, 즉 이중 버퍼 교체 == VBL 시작 == 자극 제시 시점의
% 실제 시스템 시간을 얻습니다. 이로써 비결정적인 수 밀리초 타이밍 지터가
% 있어도 매우 정확한 타임스탬프를 얻을 수 있습니다. Psychtoolbox는 시작 중에
% 필요한 모든 보정 값과 메커니즘이 정확하고 제대로 동작하는지 이중 점검하느라
% 많은 노력을 기울입니다. VBLSyncTest 스크립트로 반환되는 모든 타임스탬프의
% 정확도를 평가할 수 있습니다. 시각적 정확성 테스트는 PerceptualVBLSyncTest가
% 제공합니다. PTB는 결함 있는 그래픽 카드 드라이버가 일으킬 수 있는 문제를
% 감지하기 위해 실행 중에도 지속적으로 점검합니다.
%
% beamposition 조회가 제대로 동작하지 않거나 지원되지 않으면 PTB는 다음과 같은
% 대체 전략을 사용합니다.
%
% Microsoft Windows에서는 보통의(노이즈가 있을 수 있는) 타임스탬프만 기록합니다.
%
% MacOSX에서는 기본적으로 노이즈가 있는 타임스탬프를 기록합니다.
% MacOSX에서 Screen('Preference','VBLTimestampingmode', 1);을 설정하면 PTB는
% CoreVideo CVDisplayLink 타임스탬프를 사용하여 버퍼 교체 시점의 타임스탬프를
% 기록하려고 시도합니다. CVDisplayLink 타임스탬프의 견고성과 정밀도, 정확성은
% 10.7 이후에서 그리 좋지 않으므로, 이 대체 메커니즘은 향후 PTB 릴리스에서
% 제거될 수 있습니다. 이 조회까지 실패하면 PTB는 보정 없는 순수 타임스탬핑으로
% 돌아갑니다.
%
% OSX 10.7 이후에서 최고의 정밀도와 신뢰성을 얻으려면 PsychtoolboxKernelDriver를
% 설치하고 Intel 그래픽 카드가 아닌 NVidia 또는 AMD 그래픽 카드를 사용하시길
% 강력히 권장합니다.
%
% Linux에서는 내장 OpenML 타임스탬핑이 우선순위와 견고성, 정밀도가 가장 높으며
% 오픈 소스 그래픽 드라이버(intel, radeon, nouveau)에서 사용할 수 있습니다.
% 독점 그래픽 드라이버를 설치하여 이 기능을 쓸 수 없으면, 독점 드라이버에서
% NVidia와 AMD/ATI에 beamposition 타임스탬핑을 사용하고, 그것마저 어떤 이유로
% 실패하면 커널 수준 vbl 타임스탬핑에 해당하는 기능을 사용하며, 그다음으로
% 보정 없는 타임스탬핑을 사용합니다.
%
% PTB의 동작은 다음 명령으로 제어합니다.
% Screen('Preference', 'VBLTimestampingMode', mode); 여기서 mode는 다음 중
% 하나입니다.
%
% -1 = 모든 개선 기능을 끄고 노이즈가 있는 타임스탬프를 기록합니다. 아는 한
%      다른 심리물리학 툴킷도 이와 같은 동작을 보입니다.
%
%  0 = CoreVideo/커널 대체 메서드(OSX와 Linux)를 끄고, beamposition 스탬프나
%      beamposition을 쓸 수 없을 때 노이즈가 있는 스탬프를 사용합니다. OSX와
%      Windows의 실질적인 기본 설정입니다.
%
%  1 = beamposition을 사용합니다. 실패하면 커널 수준/CoreVideo 타임스탬프로
%      전환합니다. 그것도 실패하거나 사용할 수 없으면 노이즈가 있는 스탬프를
%      사용합니다.
%
%  2 = beamposition을 사용하되 커널 수준/CoreVideo 타임스탬프와 교차 점검합니다.
%      beamposition 모드가 실패하면 노이즈가 있는 스탬프를 사용합니다. 제대로
%      동작하는지 확인하려는 신중한 사용자를 위한 설정입니다.
%
%  3 = 항상 커널 수준/CoreVideo 타임스탬핑을 사용하고, 실패하면 노이즈가 있는
%      스탬프로 대체합니다.
%
%  4 = 지원되는 시스템 구성에서 고정밀 타임스탬핑을 위해 OpenML
%      OML_sync_control 확장을 사용하고, OpenML 메커니즘을 쓸 수 없으면
%      beamposition 조회로 대체합니다. OpenML 타임스탬핑은 현재 무료 오픈 소스
%      그래픽 드라이버에서 Linux 전용 기능입니다. Linux와 Windows의 기본 설정입니다.
%
% OS-X와 Windows의 실질적인 기본값은 "0"이고 Linux에서는 "4"입니다.
%
% beamposition 조회 테스트가 실패하면 Matlab/Octave 명령 창에 "SYNCHRONIZATION
% TROUBLE"에 관한 경고 메시지나 다른 오류 메시지가 나타납니다. 설정과 작동의
% 여러 단계에서 진단을 수행하기 때문입니다.
%
% 실패 원인은 여러 가지일 수 있습니다.
%
% 1. 평면 패널이나 프로젝터 같은 디지털 디스플레이를 비기본 해상도, 즉 정격
% 최대 해상도가 아닌 해상도로 실행하거나, 디스플레이를 90/180/270도
% 회전하는 것(예: 디스플레이를 가로 방향에서 세로 방향으로 돌리는 것).
% 이렇게 하면 타임스탬핑 코드가 가정하는 여러 전제가 깨지고 그래픽 드라이버가
% 시각 자극 제시 타이밍에 간섭을 일으킵니다. 패널을 비기본 해상도나 방향으로
% 쓰고 싶다면 패널을 기본 최대 설정과 방향으로 두고 PsychImaging()의 panelfitter와
% 디스플레이 회전 기능을 사용하십시오. panelfitter 사용법은 PanelFitterDemo.m
% 데모와 "help PanelFitterDemo"를 참고하십시오.
%
% 2. 시스템 과부하: 너무 많은 다른 응용 프로그램이 Psychtoolbox와 병렬로
% 실행되어 보정 및 테스트 루프에 심각한 타이밍 노이즈를 일으킵니다. 대처 방법은
% 'help SyncTrouble'을 참고하십시오. 비교적 드물게 일어납니다.
%
% 3. 드라이버 버그: 특정 하드웨어 + 소프트웨어 구성에 대해 Apple이나
% Microsoft에 버그 보고서를 제출하는 것 외에는 할 수 있는 일이 거의 없습니다.
% 실패의 가장 흔한 원인입니다. Psychtoolbox는 가능하면 몇 가지 흔한 문제에
% 대한 우회 설정을 활성화하려고 시도합니다. 보통은 그래픽 카드 드라이버를
% 업데이트하여 문제가 해결되는지 확인해야 합니다.
%
% 참고: 2008년 봄/여름 기준으로 WindowsXP의 ATI와 NVidia 그래픽 카드 + 드라이버
% 조합 상당수가 beamposition 조회가 특이한 방식으로 실패하게 만드는 버그를
% 가지고 있습니다. PTB가 이 실패 사례를 감지하면 정확도가 약간 낮아지는 대신
% 메커니즘을 유지하는 우회 설정을 활성화합니다. 타임스탬프는 여전히 대부분
% 지터 없이 일관되므로 타임스탬핑, 타이밍 점검, 그리고 시간 지정 자극 제시와
% 애니메이션의 기반으로 충분히 사용할 수 있습니다. 다만 Psychtoolbox가
% 디스플레이의 총 높이(보이지 않는 VBL 구간 포함)를 주사선 단위로 더 이상
% 측정할 수 없기 때문에, 반환되는 모든 타임스탬프에는 실제 자극 제시 시점을
% 기준으로 디스플레이 설정에 따라 약 20마이크로초에서 1.5밀리초 사이의 일정한
% 편향이 포함됩니다. 정확한 타임스탬프에는 정확한 높이가 중요합니다.
% Psychtoolbox는 내부 계산에 안전하고 보수적인 값을 사용하므로 결과는 일관되고
% 쓸 만하지만, 작은 일정 오프셋이 포함됩니다.
%
% 드물게 PTB의 자동 테스트가 버그를 감지하지 못해 우회 설정을 스스로
% 활성화하지 않는 경우가 있습니다. 원하면 다음 명령으로 전달하는 x 값에 4096
% (kPsychUseBeampositionQueryWorkaround)을 더해 우회 설정을 수동으로 활성화할
% 수 있습니다.
% Screen('Preference', 'ConserveVRAM', x);
%
% 이 명령을 스크립트 맨 앞, 다른 Screen() 명령보다 먼저 넣으십시오. 'x'는 최소
% 4096이어야 하며, 이 명령으로 함께 전달하려는 다른 값이 있으면 4096과 그
% 값의 합이어야 합니다. 필요할 때 수동으로 활성화할 수 있는 다른 우회 설정은
% "help ConserveVRAMSettings"를 참고하십시오.
%
% 하위 밀리초 정밀도로 다른 감각 양식이나 자극/기록 장비와 동기화해야 하는
% 등 이 작은 오프셋을 없애고 싶다면, 디스플레이의 실제 높이를 직접 알아내어
% Screen('OpenWindow')를 호출하기 전에 Psychtoolbox에 알려줄 수 있습니다.
%
% 실제 높이(예: VTOTAL)를 알게 되면 다음 함수를 호출하십시오.
% Screen('Preference', 'VBLEndlineOverride', VTOTAL);
%
% VTOTAL을 알아내는 방법: 한 가지는 Windows의 디스플레이 제어판에서 "Advanced
% Timing"이나 "Custom Timing" 설정이 있는 영역을 찾는 것입니다. 셰어웨어 도구
% "PowerStrip"(http://www.entechtaiwan.com/util/ps.shtm)도 Display Profiles ->
% Configure -> Advanced Timing -> Vertical Geometry -> "Total" 필드에서 이
% 매개변수를 바꾸고 표시할 수 있게 합니다.
%
% beamposition 방식의 정확도:
%
% OS-X 10.4.8에서 NVidia GeforceFX-5200을 단 단일 디스플레이 PowerPC G5 1.6 Ghz
% 시스템에서 beamposition 타임스탬프와 커널 수준 타임스탬프를 교차 점검한 결과,
% beamposition 타임스탬핑 정확도는 100마이크로초보다 좋았고 여러 방법 간 최대
% 편차는 200마이크로초 미만이었습니다.
%
% Windows PC 두 대(Dell Inspiron 8000 노트북, Geforce 2Go, Windows 2000,
% 그리고 NVidia Geforce 7800 GTX를 장착한 3.2 Ghz Pentium-4)에서의 초기 점검은
% 약 30마이크로초의 정밀도를 보였습니다. 여러 사용자가 자신의 시스템에서
% 비슷한 테스트 절차를 수행하여 다양한 MacOSX와 Windows 구성에서 높은 정확도와
% 신뢰성을 확인했습니다.
%
% 체계적인 연구 결과는 PsychDocumentation/ 하위 폴더의
% ECVP2010Poster_VisualTimingPrecision.pdf 파일에서 볼 수 있습니다. 이 연구는
% 다양한 하드웨어 + 운영 체제 조합과 다양한 시스템 구성에서 beamposition
% 타임스탬핑과 특히 Linux 내장 타임스탬핑의 견고성과 높은 정밀도를 확인했습니다.
% 이 PDF는 정확한 시각 자극 제시 시점 타이밍을 위한 추가 팁도 제공합니다.
%
% 최신 정보는 http://www.psychtoolbox.org의 FAQ 섹션도 확인하십시오.
%

% History:
% 17.06.2006 Written (MK).
% 16.11.2006 Updated for Windows exp. beampos support. (MK)
%  7.07.2008 More infos and troubleshooting tips. (MK)
%  3.01.2013 Some updates and cleanups. (MK)
%  6.01.2013 Add info about OSX driver bugs with Retina displays. (MK)
% 29.09.2013 Update info to current state. (MK)
% 08.04.2014 Update info to current state: OSX fallback off by default (MK)
