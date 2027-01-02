# PsychOculusVR1('HapticPulse') — 컨트롤러 햅틱 진동 펄스 실행

지정한 Oculus 컨트롤러에 지정된 지속 시간·주파수·진폭으로 햅틱 피드백 진동 펄스를 실행하고 예상 종료 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychOculusVR1('HapticPulse', hmd, OVR.ControllerType_RTouch, 0.3, 1.0, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `controllerType` | 대상 컨트롤러 상수 (`OVR.ControllerType_XXX`) | 필수 |
| `duration` | 펄스 지속 시간(초 단위, 기본 최대 `2.5`초) | `2.5` |
| `freq` | 정규화 주파수(`0.0`~`1.0`; `0`은 진행 중인 펄스 중지) | `1.0` |
| `amplitude` | 정규화 진동 세기(`0.0`~`1.0`) | `1.0` |
| `pulseEndTime` *(반환)* | 예상 진동 종료 시각(초 단위) | — |

## 주의할 점

- Oculus 런타임 1.11 기준 `freq`는 실제로 `0.5`와 `1.0` 두 단계로 양자화되어 재생됩니다.
- 기본값 `duration=2.5`에서는 비동기로 즉시 반환하지만, 그보다 짧은 `duration`을 지정하면 일부 컨트롤러에서 지속 시간이 끝날 때까지 호출이 블로킹될 수 있습니다.
- 일부 Xbox 컨트롤러와 구버전 Oculus SDK/런타임 조합에서는 햅틱 펄스가 불안정하게 동작할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('Controllers')](PsychOculusVR1-Controllers.md), [PsychOculusVR1('GetInputState')](PsychOculusVR1-GetInputState.md)</sub>
