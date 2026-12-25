# PsychOpenXR('HapticPulse') — 햅틱 피드백 펄스 발생

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`pulseEndTime = PsychOpenXR('HapticPulse', hmd, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`

지정한 `hmd`에 연결된 지정 `controllerType`에서 햅틱 피드백 펄스, 즉 컨트롤러 진동을 일으켜요.

현재 지원하는 `controllerType` 값은 다음과 같아요.

- OVR.ControllerType_XBox = Microsoft XBox 컨트롤러나 호환 게임패드예요.
- OVR.ControllerType_Remote = 연결된 리모컨이나 비슷한 것으로, 예를 들어 장치의 제어 버튼이에요.
- OVR.ControllerType_LTouch = 햅틱이 가능한 왼손 컨트롤러예요.
- OVR.ControllerType_RTouch = 햅틱이 가능한 오른손 컨트롤러예요.
- OVR.ControllerType_Touch = 햅틱이 가능한 모든 핸드 컨트롤러예요.
- OVR.ControllerType_Active = 햅틱이 가능한 모든 활성 컨트롤러예요.

`duration`은 요청하는 펄스 지속 시간(초)이에요. 기본으로는 2.5초 지속 펄스가 실행되는데, 이는 Oculus Rift CV1 터치 컨트롤러가 지원하는 최대 펄스 지속 시간이기 때문이에요. 다른 컨트롤러나 OpenXR 런타임은 펄스 지속 시간 제한이 다르거나 아예 없을 수 있어요. 지속 시간 0은 활성 OpenXR 런타임과 장치가 지원하는 최소 지속 시간에 대응해요. `freq`는 0.0~1.0 범위의 정규화 주파수이거나 더 높은 Hz 단위 주파수일 수 있어요. 값 0은 진행 중인 펄스를 꺼요. 1.0까지의 범위는 이전 Oculus VR 드라이버와의 하위 호환을 위해 0~320Hz 구간에 매핑돼요. 1보다 큰 값은 원하는 Hz 단위 주파수로 해석돼요. OpenXR 런타임과 하드웨어는 요청 주파수를 구현에 따라 정해지는 최소·최대값으로 제한하거나 몇 개의 이산 주파수로만 양자화할 수 있어요. 예를 들어 Oculus 터치 컨트롤러는 160Hz와 320Hz만 지원하고 다른 주파수는 지원하지 않아요. `amplitude`는 정규화 0.0~1.0 범위의 진동 진폭이에요.

`pulseEndTime`은 파라미터를 기준으로 예상되는 진동 종료 시간(초)을 반환해요. OpenXR 런타임과 하드웨어에 따라 부정확할 수 있어요.

일반적으로 안타깝게도 지금까지의 테스트에서는 OpenXR 런타임이 요청한 햅틱 펄스 지속 시간·주파수·타이밍을 얼마나 잘 따르는지가 크게 달라서, 햅틱 피드백에는 어느 정도 주의가 필요해요. 특정 소프트웨어와 하드웨어 조합을 맹신하지 말고, 항상 자기 설정을 직접 검증하세요.
