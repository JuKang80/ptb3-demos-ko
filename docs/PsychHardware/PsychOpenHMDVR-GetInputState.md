# PsychOpenHMDVRCore('GetInputState') — 컨트롤러 입력 상태

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`input = PsychOpenHMDVRCore('GetInputState', hmd, controllerType);`

HMD `hmd`에 연결된 컨트롤러 `controllerType`의 입력 상태를 가져와요. 이 드라이버는 전용 VR 컨트롤러를 실제로 지원하지 않으므로, 다른 드라이버와의 호환을 위해 최소한으로 쓸 수 있는 `input` 상태만 반환해요. 실제 컨트롤러 입력을 흉내 내거나 가짜로 만든 것이라 쓰임이 제한적이에요. 구체적으로는 `input.Valid`, `input.Time`, `input.Buttons` 필드만 반환되고 나머지 필드는 없어요. `input.Buttons`는 정의된 OVR.Button_XXX 필드를 일반 키보드의 비슷하거나 대응하는 버튼에 연결해요.

`controllerType`은 OVR.ControllerType_LTouch, OVR.ControllerType_RTouch, OVR.ControllerType_Touch, OVR.ControllerType_Remote, OVR.ControllerType_XBox 중 하나이거나, 현재 활성 컨트롤러를 고르는 OVR.ControllerType_Active예요.

반환 인자 `input`은 지정한 `controllerType`의 버튼과 다른 입력 요소 상태를 설명하는 필드를 담은 구조체예요.

- `Valid` — `input`에 유효한 결과가 있으면 1, 입력 상태가 유효하지 않거나 없으면 0이에요.
- `ActiveInputs` — 다음 구조체 요소 중 어떤 것이 실제 물리 입력 장치에서 온 의미 있는 입력을 담는지 정의하는 비트마스크예요. `Valid`가 전하는 내용을 범주별로 나눈 더 세밀한 보고예요. 해당 입력 범주가 유효하면, 즉 실제 물리 입력 요소·컨트롤러 등에서 온 입력 데이터가 제공되면 다음 플래그가 논리 OR로 합쳐져요. +1 = 'Buttons'가 실제 버튼·스위치에서 입력을 받아요. +2 = 'Touches'가 실제 터치·근접 센서나 제스처 인식기에서 입력을 받아요. +4 = 'Trigger'가 실제 아날로그 트리거 센서나 제스처 인식기에서 입력을 받아요. +8 = 'Grip'이 실제 아날로그 그립 센서나 제스처 인식기에서 입력을 받아요. +16 = 'Thumbstick'이 실제 엄지스틱·조이스틱·트랙패드 같은 2D 센서에서 입력을 받아요.
- `Time` — 컨트롤러 입력 상태가 마지막으로 바뀐 시각이에요.
- `Buttons` — 컨트롤러 버튼 상태를 담은 벡터로, 일반 키보드에 대해 KbCheck()가 반환하는 'keyCode' 벡터와 비슷해요. 벡터의 각 위치는 특정 버튼이 눌렸는지(1) 풀렸는지(0)를 보고해요. OVR.Button_XXX 상수로 버튼을 위치에 연결하세요.

[역주] PsychOpenHMDVR 메인 페이지에 실린 하위 명령인데 호출 구문은 `PsychOpenHMDVRCore`로 적혀 있어요. 또 앞부분에서는 Valid·Time·Buttons만 반환된다고 하면서 뒤에서는 ActiveInputs 필드도 설명해, 이 드라이버에서 ActiveInputs가 실제로 반환되는지는 미확인이에요.
