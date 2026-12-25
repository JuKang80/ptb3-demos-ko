# PsychOculusVR1('GetInputState') — 컨트롤러 입력 상태 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`input = PsychOculusVR1('GetInputState', hmd, controllerType);`

HMD `hmd`에 연결된 컨트롤러 `controllerType`의 입력 상태를 가져와요. `controllerType`은 `OVR.ControllerType_LTouch`, `OVR.ControllerType_RTouch`, `OVR.ControllerType_Touch`, `OVR.ControllerType_Remote`, `OVR.ControllerType_XBox` 중 하나이거나, 현재 활성화된 컨트롤러를 고르는 `OVR.ControllerType_Active`예요.

반환값 `input`은 지정한 `controllerType`의 버튼과 다른 입력 요소 상태를 설명하는 필드를 담은 구조체예요. `Valid`는 `input`에 유효한 결과가 있으면 1, 입력 상태가 유효하지 않거나 쓸 수 없으면 0이에요. `ActiveInputs`는 아래 구조체 요소 중 어떤 것이 실제 물리 입력 장치에서 온 의미 있는 입력을 담고 있는지 정의하는 비트마스크예요. `Valid`가 전하는 내용을 범주별로 더 잘게 나눈 보고이며, 해당 입력 범주가 유효하면, 즉 어떤 물리 입력 요소나 컨트롤러 등에서 실제 입력 데이터를 받으면 다음 플래그들이 논리 OR로 합쳐져요. +1은 `Buttons`가 터치/XBox/Oculus 리모컨 같은 실제 버튼이나 스위치에서 입력을 받는 경우, +2는 `Touches`가 터치 컨트롤러 같은 실제 터치 센서나 제스처 인식기에서 입력을 받는 경우, +4는 `Trigger`가 터치나 XBox 컨트롤러 같은 실제 아날로그 트리거 센서에서 입력을 받는 경우, +8은 `Grip`이 터치 컨트롤러에서 입력을 받는 경우, +16은 `Thumbstick`이 터치 컨트롤러나 XBox 컨트롤러 같은 실제 썸스틱에서 입력을 받는 경우예요.

`Time`은 컨트롤러 입력 상태가 마지막으로 바뀐 시각이에요. `Buttons`는 일반 키보드에서 KbCheck()가 반환하는 `keyCode` 벡터와 비슷한, 컨트롤러 버튼 상태를 담은 벡터예요. 벡터의 각 위치는 특정 버튼이 눌렸는지(1) 놓였는지(0)를 보고하며, 버튼과 위치를 대응시키는 데 `OVR.Button_XXX` 상수를 써요. `Touches`는 터치 버튼용이라는 점만 빼면 `Buttons`와 같고, 터치 지점과 위치를 대응시키는 데 `OVR.Touch_XXX` 상수를 써요.

`Trigger`(1/2)는 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이며 필터링과 데드존이 적용돼요. `TriggerNoDeadzone`(1/2)은 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이며 필터링만 돼요. `TriggerRaw`(1/2)는 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이며 필터링되지 않은 원시값이에요. `Grip`(1/2)은 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이며 필터링과 데드존이 적용돼요. `GripNoDeadzone`(1/2)은 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이며 필터링만 돼요. `GripRaw`(1/2)는 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이며 필터링되지 않은 원시값이에요.

`Thumbstick`은 2x2 행렬이에요. 1열에는 왼쪽 썸스틱의 [x;y] 축 값이, 2열에는 오른쪽 스틱의 [x;y] 축 값이 들어 있어요. 값 범위는 -1~+1이며 필터링과 데드존이 적용돼요. `ThumbstickNoDeadzone`은 `Thumbstick`과 같지만 필터링만 되고 데드존은 적용되지 않아요. `ThumbstickRaw`는 데드존이나 필터링이 적용되지 않은 `Thumbstick` 원시 데이터예요.

[역주] 원문에 `ThumbstickRaw` 설명이 "raw date"로 적혀 있어요. "raw data"의 오타로 보여요.
