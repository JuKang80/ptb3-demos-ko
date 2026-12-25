# PsychVRHMD('GetInputState') — 컨트롤러 입력 상태 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`input = PsychVRHMD('GetInputState', hmd, controllerType);`

HMD `hmd`에 연결된 컨트롤러 `controllerType`의 입력 상태를 가져와요. 하위 드라이버가 전용 VR 컨트롤러를 지원하지 않으면(GetInfo의 VRControllersSupported가 0이면) 실제 컨트롤러 입력을 에뮬레이션·가짜로 만든 최소한의 `input` 상태만 반환돼 쓸모가 제한적이에요. 에뮬레이션 컨트롤러에서는 input.Valid, input.Time, input.Buttons 필드만 반환되고 나머지 필드는 없어요.

`controllerType`은 OVR.ControllerType_LTouch, OVR.ControllerType_RTouch, OVR.ControllerType_Touch, OVR.ControllerType_Remote, OVR.ControllerType_XBox 중 하나이거나, 현재 활성 컨트롤러를 고르는 OVR.ControllerType_Active일 수 있어요.

반환값 `input`은 지정한 컨트롤러의 버튼 등 입력 요소 상태를 설명하는 구조체예요.

- `Valid`: 유효한 결과를 담으면 1, 입력 상태가 유효하지 않거나 이용 불가면 0
- `ActiveInputs`: 아래 구조체 요소 중 실제 물리 입력원에서 의미 있는 입력을 받는 것을 정의하는 비트마스크예요. +1은 Buttons, +2는 Touches, +4는 Trigger, +8은 Grip, +16은 Thumbstick, +32는 Thumbstick2가 실제 입력을 받을 때 논리합으로 더해져요.
- `Time`: 컨트롤러 입력 상태가 마지막으로 바뀐 시각
- `Buttons`: 일반 키보드의 KbCheck가 반환하는 keyCode 벡터와 비슷한 버튼 상태 벡터예요. 각 위치가 특정 버튼의 눌림(1)·놓임(0)을 보고하고, OVR.Button_XXX 상수로 버튼과 위치를 대응시켜요.
- `Touches`: Buttons와 같지만 터치 버튼용이에요. OVR.Touch_XXX 상수로 터치 지점과 위치를 대응시켜요.
- `Trigger`(1/2): 왼쪽(1)·오른쪽(2) 트리거로, 값 범위 0.0~1.0, 필터링과 데드존 적용
- `TriggerNoDeadzone`(1/2): 왼쪽·오른쪽 트리거, 0.0~1.0, 필터링만 적용
- `TriggerRaw`(1/2): 왼쪽·오른쪽 트리거, 0.0~1.0, 필터링 없는 원시값
- `Grip`(1/2): 왼쪽·오른쪽 그립 버튼, 0.0~1.0, 필터링과 데드존 적용
- `GripNoDeadzone`(1/2): 왼쪽·오른쪽 그립 버튼, 0.0~1.0, 필터링만 적용
- `GripRaw`(1/2): 왼쪽·오른쪽 그립 버튼, 0.0~1.0, 원시값
- `Thumbstick`: 2×2 행렬로, 1열은 왼쪽 썸스틱 [x;y] 축 값, 2열은 오른쪽 스틱 [x;y] 축 값이에요. 값 범위 -1~+1, 필터링과 데드존 적용
- `ThumbstickNoDeadzone`: Thumbstick과 같지만 데드존 없음
- `ThumbstickRaw`: 데드존·필터링 없는 Thumbstick 원시 데이터

일부 OpenXR 런타임 장치는 손 컨트롤러별 두 번째 썸스틱·조이스틱·트랙패드 같은 보조 2D 입력원용 `Thumbstick2` 필드도 노출할 수 있어요. 이 필드의 존재는 ActiveInputs에 +32 플래그가 있을 때만 보장돼요.

[역주] 원문에 "raw date"(data의 오타로 보임) 표기가 있어요.
