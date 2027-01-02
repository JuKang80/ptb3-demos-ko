# PsychOculusVR1('Controllers') — 연결된 컨트롤러 비트마스크 조회

지정한 Oculus HMD에 연결된 컨트롤러 종류를 `OVR.ControllerType_XXX` 플래그 조합 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
controllers = PsychOculusVR1('Controllers', hmd);
hasTouch = bitand(controllers, OVR.ControllerType_Touch) ~= 0;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `controllers` *(반환)* | 연결된 컨트롤러의 `OVR.ControllerType_XXX` 비트마스크 | — |

## 주의할 점

- HMD를 연 이후 컨트롤러를 핫플러그로 연결하거나 분리한 변화는 반영되지 않으며 `Open` 시점의 상태만 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('GetInputState')](PsychOculusVR1-GetInputState.md), [PsychOculusVR1('HapticPulse')](PsychOculusVR1-HapticPulse.md)</sub>
