# PsychOpenHMDVRCore('HapticPulse') — 컨트롤러 햅틱 진동 펄스 실행

OpenHMD 장치에 연결된 지정 컨트롤러에 지속 시간·주파수·진폭을 지정해 햅틱 피드백 펄스를 실행하고 예상 종료 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychOpenHMDVRCore('HapticPulse', openhmdPtr, OVR.ControllerType_RTouch, 0.3, 1.0, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `controllerType` | 대상 컨트롤러 상수 (`OVR.ControllerType_XXX`) | 필수 |
| `duration` | 펄스 지속 시간(초 단위) | `2.5` (즉시 반환) |
| `freq` | 정규화 진동 주파수 (`0.0`~`1.0`; `0`=진행 중인 펄스 즉시 중지) | `1.0` |
| `amplitude` | 정규화 진동 세기 (`0.0`~`1.0`) | `1.0` |
| `pulseEndTime` *(반환)* | 호출 시점 추정 펄스 종료 절대 시각(초) | — |

## 주의할 점

- `duration`을 생략(기본 `2.5`초)하면 비동기로 즉시 반환하지만, `2.5`초 이외의 값을 지정하면 일부 컨트롤러에서 지속 시간 동안 스크립트 실행이 블로킹될 수 있습니다.
- 진행 중인 펄스를 조기 중단하려면 `freq=0`으로 다시 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-HapticPulse](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-HapticPulse) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetInputState')](PsychOpenHMDVRCore-GetInputState.md)</sub>
