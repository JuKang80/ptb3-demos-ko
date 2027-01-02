# PsychOpenXR('Controllers') — 연결된 컨트롤러 비트마스크 조회

지정한 OpenXR 장치에 연결된 컨트롤러 종류를 `OVR.ControllerType_XXX` 플래그 조합 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
controllers = PsychOpenXR('Controllers', hmd);
hasTouch = bitand(controllers, OVR.ControllerType_Touch) ~= 0;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `controllers` *(반환)* | 연결된 컨트롤러의 `OVR.ControllerType_XXX` 비트마스크 | — |

## 주의할 점

- 개별 컨트롤러 플래그 상수는 `GetInputState`에서 사용하는 `OVR.ControllerType_XXX` 정의를 따릅니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('GetInputState')](PsychOpenXR-GetInputState.md), [PsychOpenXR('HapticPulse')](PsychOpenXR-HapticPulse.md)</sub>
