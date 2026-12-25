# PsychOpenXR('GetInputState') — 컨트롤러 입력 상태 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`input = PsychOpenXR('GetInputState', hmd, controllerType);`

장치 `hmd`에 연결된 컨트롤러 `controllerType`의 입력 상태를 가져와요.

`controllerType`은 OVR.ControllerType_LTouch, OVR.ControllerType_RTouch, OVR.ControllerType_Touch, OVR.ControllerType_Remote, OVR.ControllerType_XBox 중 하나이거나, 현재 활성 컨트롤러를 고르는 OVR.ControllerType_Active일 수 있어요.

반환 인자 `input`은 지정한 `controllerType`의 버튼과 다른 입력 요소 상태를 설명하는 필드가 담긴 구조체예요. 필드는 다음과 같아요.

- `Valid` = `input`에 유효한 결과가 들어 있으면 1, 입력 상태가 유효하지 않거나 쓸 수 없으면 0이에요.
- `Time` = 컨트롤러 입력 상태가 마지막으로 바뀐 시간이에요.
- `ActiveInputs` = 다음 구조체 요소 중 어느 것이 실제 물리 입력 소스 장치에서 온 의미 있는 입력을 담고 있는지 정의하는 비트마스크예요. `Valid`가 전하는 내용을 범주별로 나눈 더 세밀한 보고예요. 해당 입력 범주가 유효하면, 즉 실제 물리 입력 소스 요소·컨트롤러 등에서 실제 입력 데이터가 제공되면 다음 플래그들이 논리 OR로 합쳐져요.
  - +1 = `Buttons`가 실제 버튼이나 스위치에서 입력을 받아요.
  - +2 = `Touches`가 실제 터치·근접 센서나 제스처 인식기에서 입력을 받아요.
  - +4 = `Trigger`가 실제 아날로그 트리거 센서나 제스처 인식기에서 입력을 받아요.
  - +8 = `Grip`이 실제 아날로그 그립 센서나 제스처 인식기에서 입력을 받아요.
  - +16 = `Thumbstick`이 실제 썸스틱·조이스틱·트랙패드나 비슷한 2D 센서에서 입력을 받아요.
  - +32 = `Thumbstick2`가 실제 두 번째 썸스틱·조이스틱·트랙패드나 비슷한 2D 센서에서 입력을 받아요.
- `Buttons` = 컨트롤러 버튼 상태 벡터로, 일반 키보드용 KbCheck()가 반환하는 `keyCode` 벡터와 비슷해요. 벡터의 각 위치는 특정 버튼이 눌렸는지(1) 놓였는지(0)를 보고해요. OVR.Button_XXX 상수로 버튼을 위치에 매핑하세요.
- `Touches` = `Buttons`와 같지만 터치 버튼용이에요. OVR.Touch_XXX 상수로 터치 지점을 위치에 매핑하세요.
- `Trigger`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이고 필터링과 데드존이 적용돼요.
- `TriggerNoDeadzone`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이고 필터링돼요.
- `TriggerRaw`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0인 필터링되지 않은 원시 값이에요.
- `Grip`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이고 필터링과 데드존이 적용돼요.
- `GripNoDeadzone`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이고 필터링돼요.
- `GripRaw`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0인 필터링되지 않은 원시 값이에요.
- `Thumbstick` = 2x2 행렬이에요. 1열에는 왼쪽 썸스틱의 [x;y] 축 값이, 2열에는 오른쪽 스틱의 [x;y] 축 값이 들어 있어요. 값 범위는 -1~+1이고 필터링과 데드존이 적용돼요.
- `ThumbstickNoDeadzone` = `Thumbstick`과 같고 필터링되지만 데드존은 적용되지 않아요.
- `ThumbstickRaw` = 데드존이나 필터링이 적용되지 않은 `Thumbstick` raw date예요.
- `Thumbstick2` = `Thumbstick`과 같지만 각 손에 두 번째 2D 입력 장치가 있는 장치용으로, 예를 들어 두 번째 썸스틱이나 트랙패드예요.

[역주] 원문은 `ThumbstickRaw` 설명에서 "raw date"로 적어요. raw data의 오타로 보여요.
