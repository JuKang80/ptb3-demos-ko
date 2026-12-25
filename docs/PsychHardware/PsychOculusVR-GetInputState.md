# PsychOculusVRCore('GetInputState') — 컨트롤러 입력 상태

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`input = PsychOculusVRCore('GetInputState', hmd, controllerType);`

HMD `hmd`에 연결된 `controllerType` 컨트롤러의 입력 상태를 가져와요. 이 드라이버는 전용 VR 컨트롤러를 지원하지 않아 다른 드라이버와의 호환용으로 최소한의 입력 상태만 반환하고, 실제 컨트롤러 입력을 흉내 내는 방식이라 쓸모가 제한적이에요. `controllerType`은 `OVR.ControllerType_LTouch`, `_RTouch`, `_Touch`, `_Remote`, `_XBox`, 또는 현재 활성 컨트롤러를 고르는 `_Active` 중 하나예요.

반환 구조체 `input`의 필드는 다음과 같아요. `Valid`는 결과가 유효하면 1, 아니면 0이며, 연결된 키보드로 `KbCheck`를 이용해 가짜 버튼을 흉내 낼 수 있어 항상 1이에요. `ActiveInputs`는 키보드 에뮬레이션으로 유효한 `Buttons` 입력이 있음을 뜻하는 1이에요. `Time`은 컨트롤러 입력 상태가 마지막으로 바뀐 시각이에요. `Buttons`는 `KbCheck`의 `keyCode` 벡터와 비슷한 버튼 상태 벡터로, 각 위치가 특정 버튼의 눌림(1)·놓임(0)을 나타내고 `OVR.Button_XXX` 상수로 버튼과 위치를 대응시켜요. `input.Buttons`는 `OVR.Button_XXX` 필드를 일반 키보드의 비슷하거나 대응하는 버튼에 연결해요.

[역주] 호출 구문은 `PsychOculusVRCore`로 적혀 있어요. 또 원문은 반환 필드가 `Valid`, `Time`, `Buttons`뿐이라고 했다가 이어서 `ActiveInputs`도 설명해요.
