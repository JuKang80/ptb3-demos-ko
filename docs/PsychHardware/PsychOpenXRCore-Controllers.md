# PsychOpenXRCore('Controllers') — 사용 가능한 컨트롤러 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-Controllers
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`controllerTypes = PsychOpenXRCore('Controllers', openxrPtr);`

OpenXR 장치 `openxrPtr`에서 현재 사용 가능하고 활성 상태인 컨트롤러를 반환해요.

반환값 `controllerTypes`는 다음 플래그들의 논리 OR일 수 있어요.

- `OVR.ControllerType_LTouch` — 왼쪽 터치 컨트롤러(왼쪽 추적 손)예요.
- `OVR.ControllerType_RTouch` — 오른쪽 터치 컨트롤러(오른쪽 추적 손)예요.
- `OVR.ControllerType_Remote` — 연결된 리모컨이나 비슷한 것, 예를 들어 HMD의 컨트롤 버튼이에요.
- `OVR.ControllerType_XBox` — Microsoft XBox 컨트롤러나 동등한 게임패드예요.

같이 보기: GetInputState, HapticPulse
