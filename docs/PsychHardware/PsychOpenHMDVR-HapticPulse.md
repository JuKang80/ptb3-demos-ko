# PsychOpenHMDVR('HapticPulse') — 컨트롤러 햅틱 진동 펄스 실행

지정한 OpenHMD 연결 컨트롤러에 지속 시간·주파수·진폭을 지정해 햅틱 진동 피드백을 실행합니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychOpenHMDVR('HapticPulse', hmd, OVR.ControllerType_RTouch, 0.3, 1.0, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `controllerType` | 대상 컨트롤러 상수 (`OVR.ControllerType_XXX`) | 필수 |
| `duration` | 펄스 지속 시간(초 단위, 기본 최대 `2.5`초) | `2.5` |
| `freq` | 정규화 주파수(`0.0`~`1.0`; `0`은 진행 중인 펄스 중지) | `1.0` |
| `amplitude` | 정규화 진동 세기(`0.0`~`1.0`) | `1.0` |
| `pulseEndTime` *(반환)* | 펄스 종료 예정 시각 | — |

## 주의할 점

- 진행 중인 햅틱 진동을 즉시 멈추려면 `freq=0`으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('Controllers')](PsychOpenHMDVR-Controllers.md), [PsychOpenHMDVRCore('HapticPulse')](PsychOpenHMDVRCore-HapticPulse.md)</sub>
