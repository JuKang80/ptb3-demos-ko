# PsychOculusVR('Controllers') — 연결된 컨트롤러 비트마스크 조회

지정한 Oculus HMD에 연결된 컨트롤러 종류를 `OVR.ControllerType_XXX` 플래그 조합 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
controllerMask = PsychOculusVR('Controllers', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `controllerMask` *(반환)* | 연결된 컨트롤러의 `OVR.ControllerType_XXX` 비트마스크 | — |

## 주의할 점

- 클래식 `PsychOculusVR` 드라이버(DK1·DK2)는 전용 VR 컨트롤러를 지원하지 않아 항상 `0`을 반환합니다.
- HMD를 연 이후의 컨트롤러 핫플러그(연결·해제)는 반영되지 않으며 `Open` 시점의 상태만 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('GetInputState')](PsychOculusVR-GetInputState.md), [PsychOculusVR('HapticPulse')](PsychOculusVR-HapticPulse.md)</sub>
