# PsychOpenXRCore('Controllers') — 사용 가능한 컨트롤러 조회

지정한 OpenXR 장치에서 현재 연결되어 활성 상태인 컨트롤러 종류를 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
controllerTypes = PsychOpenXRCore('Controllers', openxrPtr);
hasLeftTouch = bitand(controllerTypes, OVR.ControllerType_LTouch) > 0;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | `PsychOpenXRCore('Open')`으로 얻은 OpenXR 장치 핸들 | 필수 |
| `controllerTypes` *(반환)* | 활성 컨트롤러 플래그의 논리합(OR): `OVR.ControllerType_LTouch`(왼손 터치), `OVR.ControllerType_RTouch`(오른손 터치), `OVR.ControllerType_Remote`(리모컨·HMD 버튼), `OVR.ControllerType_XBox`(Xbox·동등 게임패드) | — |

## 주의할 점

- 여러 컨트롤러가 동시에 활성일 수 있으므로 단일 값 비교 대신 `bitand`로 각 `OVR.ControllerType_*` 플래그를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Controllers](https://psychtoolbox.org/docs/PsychOpenXRCore-Controllers) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetInputState')](PsychOpenXRCore-GetInputState.md), [PsychOpenXRCore('HapticPulse')](PsychOpenXRCore-HapticPulse.md)</sub>
