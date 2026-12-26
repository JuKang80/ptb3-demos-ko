# PsychOpenHMDVRCore('GetInputState') — 컨트롤러 입력 상태 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetInputState
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`input = PsychOpenHMDVRCore('GetInputState', openhmdPtr, controllerType);`

OpenHMD 장치 `openhmdPtr`에 연결된 입력 장치 `controllerType`의 현재 상태를 반환해요.

`controllerType`은 다음 값들의 마스크일 수 있어요.

[역주] 원문은 `follwing`으로 표기해요. 올바른 철자는 following이에요.

- `OVR.ControllerType_LTouch` = 왼쪽 터치 컨트롤러(왼쪽 추적 손)예요.
- `OVR.ControllerType_RTouch` = 오른쪽 터치 컨트롤러(오른쪽 추적 손)예요.
- `OVR.ControllerType_Remote` = Oculus 리모컨이나 그 밖의 리모컨 / HMD 컨트롤이에요.
- `OVR.ControllerType_XBox` = XBox 컨트롤러예요. 현재는 지원하지 않아요.
- `OVR.ControllerType_Active` = 연결돼 있고 활성화된 컨트롤러예요.

`input`은 컨트롤러의 다음 상태 값을 알려 주는 필드를 가진 구조체예요.

- `Valid` = `input`에 유효한 결과가 있으면 1, 입력 상태를 쓸 수 없거나 유효하지 않으면 0이에요.
- `ActiveInputs` = `input` 중 유효한 결과가 있는 항목의 비트 마스크예요. 입력을 전혀 쓸 수 없으면 0이에요. 해당 입력 범주가 유효하면, 즉 실제 물리 입력 소스 요소·컨트롤러 등에서 실제 입력 데이터를 제공받으면 다음 플래그들이 논리 OR로 합쳐져요.

[역주] 원문은 실제 입력 데이터를 `actual input date`로 표기해요. 문맥상 data의 오타로 보여요.

  - +1 = `Buttons`가 실제 버튼이나 스위치에서 입력을 받아요.
  - +2 = `Touches`가 실제 터치/근접 센서나 제스처 인식기에서 입력을 받아요.
  - +4 = `Trigger`가 실제 아날로그 트리거 센서나 제스처 인식기에서 입력을 받아요.
  - +8 = `Grip`이 실제 아날로그 그립 센서나 제스처 인식기에서 입력을 받아요.
  - +16 = `Thumbstick`이 실제 썸스틱, 조이스틱, 트랙패드나 비슷한 2D 센서에서 입력을 받아요.
- `Time` = 컨트롤러 상태가 마지막으로 업데이트된 시각(초)이에요.
- `Buttons` = 각 위치의 값이 특정 버튼이 눌렸는지(1) 떼어졌는지(0)에 대응하는 벡터예요. `OVR.Button_XXX` 상수가 버튼 이름을 벡터 인덱스에 대응시켜요(`KbName()`이 `KbCheck()`에 대해 하는 것과 같아요).

[역주] 원문은 `specifc`로 표기해요. 올바른 철자는 specific이에요.

- `Touches` = `OVR.Touch_XXX` 상수가 설명하는 터치 값을 담은 벡터예요. `Buttons`처럼 동작해요.
- `Trigger`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거예요. 값 범위는 0.0–1.0이고, 필터링과 데드존이 적용돼요.
- `TriggerNoDeadzone`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거예요. 값 범위는 0.0–1.0이고, 필터링돼요.
- `TriggerRaw`(1/2) = 왼쪽(1)과 오른쪽(2) 트리거예요. 값 범위는 0.0–1.0이고, 필터링되지 않은 원시 값이에요.
- `Grip`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼이에요. 값 범위는 0.0–1.0이고, 필터링과 데드존이 적용돼요.
- `GripNoDeadzone`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼이에요. 값 범위는 0.0–1.0이고, 필터링돼요.
- `GripRaw`(1/2) = 왼쪽(1)과 오른쪽(2) 그립 버튼이에요. 값 범위는 0.0–1.0이고, 필터링되지 않은 원시 값이에요.
- `Thumbstick` = 2x2 행렬이에요. 1열에는 왼쪽 썸스틱의 [x;y] 축 값이, 2열에는 오른쪽 스틱의 [x;y] 축 값이 들어 있어요. 값 범위는 -1에서 +1이고, 필터링과 데드존이 적용돼요.
- `ThumbstickNoDeadzone` = `Thumbstick`과 같고 필터링되지만 데드존은 적용되지 않아요.
- `ThumbstickRaw` = 데드존이나 필터링이 적용되지 않은 `Thumbstick` 원시 데이터예요.

[역주] 원문은 `raw date`로 표기해요. 문맥상 raw data의 오타로 보여요.

같이 보기: `Start`, `Stop`, `GetTrackingState`
