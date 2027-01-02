# PsychOculusVR('HapticPulse') — 컨트롤러 햅틱 펄스 (호환용 무동작)

지정한 컨트롤러에 햅틱 피드백 펄스를 요청합니다. 클래식 Oculus 드라이버는 햅틱 하드웨어를 지원하지 않아 실제 진동 없이 호환용 종료 시각만 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychOculusVR('HapticPulse', hmd, OVR.ControllerType_RTouch, 0.2, 1.0, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `controllerType` | 대상 컨트롤러 상수 (`OVR.ControllerType_XXX`) | 필수 |
| `duration` | 펄스 지속 시간 | `2.5` |
| `freq` | 펄스 주파수 | `1.0` |
| `amplitude` | 펄스 진폭(세기) | `1.0` |
| `pulseEndTime` *(반환)* | 에뮬레이션된 펄스 종료 예정 시각 | — |

## 주의할 점

- 클래식 `PsychOculusVR` 드라이버는 햅틱 피드백을 지원하지 않으며, 다른 VR 드라이버와의 코드 호환을 위해 일관된 가상의 `pulseEndTime`만 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('Controllers')](PsychOculusVR-Controllers.md), [PsychOculusVR('GetInputState')](PsychOculusVR-GetInputState.md)</sub>
