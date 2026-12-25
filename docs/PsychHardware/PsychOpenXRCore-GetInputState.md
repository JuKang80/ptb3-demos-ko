# PsychOpenXRCore('GetInputState') — 입력 장치 상태 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-GetInputState
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`input = PsychOpenXRCore('GetInputState', openxrPtr, controllerType);`

OpenXR 장치 `openxrPtr`에 연결된 입력 장치 `controllerType`의 현재 상태를 반환해요.

`controllerType`은 다음 값 중 하나예요.

- `OVR.ControllerType_LTouch` = 왼쪽 터치 컨트롤러(추적되는 왼손)
- `OVR.ControllerType_RTouch` = 오른쪽 터치 컨트롤러(추적되는 오른손)
- `OVR.ControllerType_Remote` = 연결된 리모컨이나 비슷한 것, 예를 들어 HMD의 제어 버튼
- `OVR.ControllerType_XBox` = Microsoft XBox 컨트롤러나 그에 준하는 게임패드
- `OVR.ControllerType_Active` = 연결돼 활성 상태인 컨트롤러 아무것

`input`은 컨트롤러의 다음 상태 값을 보고하는 필드를 가진 구조체예요.

- `Valid`: `input`에 유효한 결과가 있으면 1, 입력이 완전히 사용 불가하면 0을 보고해요. 예를 들어 연결돼 활성 상태인 입력 하드웨어가 없거나, Psychtoolbox가 XR 입력 포커스를 잃은 경우예요.
- `ActiveInputs`: `input` 중 어느 것이 유효한 결과를 담는지 나타내는 비트마스크이거나, 입력이 완전히 사용 불가하면 0이에요. 해당 입력 범주가 유효하면, 즉 어떤 물리적 입력 소스 요소·컨트롤러 등에서 실제 입력 데이터를 받으면 다음 플래그들이 논리합(OR)돼요. +1 = `Buttons`가 실제 버튼·스위치에서 입력을 받음, +2 = `Touches`가 실제 터치·근접 센서나 동작 인식기에서 입력을 받음, +4 = `Trigger`가 실제 아날로그 트리거 센서나 동작 인식기에서 입력을 받음, +8 = `Grip`이 실제 아날로그 그립 센서나 동작 인식기에서 입력을 받음, +16 = `Thumbstick`이 실제 엄지스틱·조이스틱·트랙패드나 비슷한 2D 센서에서 입력을 받음, +32 = `Thumbstick2`가 실제 보조 엄지스틱·조이스틱·트랙패드나 비슷한 2D 센서에서 입력을 받음.
- `Time`: 컨트롤러 상태가 마지막으로 갱신된 시간(초)이에요.
- `Buttons`: 각 위치 값이 특정 버튼이 눌렸는지(1) 놓였는지(0)에 대응하는 벡터예요. OVR.Button_XXX 상수가 버튼 이름을 벡터 인덱스에 대응시켜요(KbName()이 KbCheck()에 대해 하는 것처럼요).
- `Touches`: OVR.Touch_XXX 상수가 설명하는 터치 값 벡터예요. `Buttons`처럼 동작해요.
- `Trigger`(1/2): 왼쪽(1)과 오른쪽(2) 트리거로, 값 범위는 0.0~1.0이에요.
- `Grip`(1/2): 왼쪽(1)과 오른쪽(2) 그립 버튼으로, 값 범위는 0.0~1.0이에요.
- `Thumbstick`: 2x2 행렬로, 1열은 왼쪽 엄지스틱 `[x ; y]` 축 값, 2열은 오른쪽 스틱 `[x ; y]` 축 값을 담아요. 값 범위는 -1~+1이에요. 일부 컨트롤러에는 엄지스틱 대신 트랙패드가 있는데, 2D 입력이므로 Thumbstick으로 노출돼요.
- `Thumbstick2`: 2x2 행렬로, 1열은 왼쪽 엄지스틱 `[x ; y]` 축 값, 2열은 오른쪽 엄지스틱 `[x ; y]` 축 값을 담아요. 값 범위는 -1~+1이에요. 손마다 두 번째 엄지스틱이 있는 컨트롤러는 드물고, 흔히 엄지스틱 대신 트랙패드예요.

[역주] 원문에 "input date"라고 적혀 있어요. "input data"의 오타로 보여요. 또 "specifc"라고 적혀 있어 "specific"의 오타예요.

같이 보기: Start, Stop, GetTrackingState, GetTrackersState
