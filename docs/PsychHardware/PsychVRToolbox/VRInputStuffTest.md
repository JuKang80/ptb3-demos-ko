# VRInputStuffTest — VR 장치 입력 기능 테스트

- 원문: https://psychtoolbox.org/docs/VRInputStuffTest
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`VRInputStuffTest([withHapticFeedback=0][, withMTStressTest=0][, specialReqs='DebugDisplay'][, refSpace][, withGazeTracking=0][, withHandTracking=0])`

VR 장치 관련 입력 기능을 테스트해요. 사용 가능한 컨트롤러와 입력 관련 속성을 열거하려 시도하고, 키 입력이나 컨트롤러 버튼 입력 뒤에는 연결된 컨트롤러의 버튼·센서·트리거 등 실시간 상태를 보고해요.

- `withHapticFeedback`를 1로 설정하면 좌우 핸드 컨트롤러의 햅틱 피드백도 시험해요. 오른쪽 컨트롤러 A/B 버튼, 왼쪽 컨트롤러 X/Y 버튼으로 저주파·고주파 진동을 내요. 기본값에서는 컨트롤러 배터리를 빨리 소모해 시험하지 않아요.
- `withMTStressTest`를 1로 설정하면 단일 스레딩에서 멀티 스레딩으로의 실시간 전환을 테스트해요. 멀티 스레딩 모드는 효율이 낮고 마감 누락이나 낮은 애니메이션 속도에 취약하지만, 'Stop'된 3D 모드의 시각을 안정시키고 대부분의 OpenXR 런타임에서 그럴듯한 프레임 제시 타이밍과 타임스탬핑에 필요해요.
- `specialReqs`로는 드라이버에 추가 basicRequirements를 넘길 수 있어요. 예: ForceSize=1230x4560(눈별 이미지 크기 강제), Use2DViewsWhen3DStopped, 2DViewDistMeters=2.1(기본 1미터), DontCareAboutVisualGlitchesWhenStopped, ForbidMultiThreading, DebugDisplay(기본값).
- `refSpace`가 0이 아니면 OpenXR 참조 공간을 고를 수 있어요(다른 드라이버에서는 무시). 1은 머리 고정, 2는 로컬(드라이버 기본값), 3은 스테이지 참조 공간이에요. 3은 지원이 의무가 아니라 실패할 수 있지만, 테스트한 Linux·Windows OpenXR 런타임 4개 중 4개가 지원했다고 해요.
- `withGazeTracking`이 0이 아니면 시선 추적 기본 테스트를 켜요. 1은 2D 시선 위치, 2는 3D 시선 광선까지 시각화해요.
- `withHandTracking`이 0이 아니면 손 추적 기본 테스트를 켜요. 1은 측정한 손 관절 위치를 시각화해요.

키 입력(또는 컨트롤러 Enter/Back 버튼) 뒤에는 핸드 컨트롤러의 추적 위치와 방향을 시각화하고, 트리거·그립 버튼과 엄지스틱 움직임으로 시각 효과를 낼 수 있어요.

테스트 환경으로는 XBox 컨트롤러, Oculus 리모컨, Rift CV-1의 Oculus Touch 컨트롤러 두 개(Windows-10과 Linux, Windows의 OculusVR v1 런타임, Monado·OculusVR·SteamVR 등 OpenXR 런타임), HTC Vive Pro Eye의 Vive Wand 컨트롤러와 내장 양안 시선 추적기가 적혀 있어요.

[역주] 원문에 "basicRequirments" 오타가 있어요(basicRequirements가 맞음).
