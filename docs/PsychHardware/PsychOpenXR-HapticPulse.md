# PsychOpenXR('HapticPulse') — OpenXR 컨트롤러 햅틱 진동 펄스 실행

지정한 OpenXR 컨트롤러에 지속 시간·주파수·진폭을 지정해 햅틱 진동 피드백을 발생시키고 예상 종료 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychOpenXR('HapticPulse', hmd, OVR.ControllerType_RTouch, 0.3, 160, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `controllerType` | `OVR.ControllerType_XBox`, `_Remote`, `_LTouch`, `_RTouch`, `_Touch`, `_Active` 중 하나 | 필수 |
| `duration` | 펄스 지속 시간(초 단위; `0`=런타임·장치가 지원하는 최소 지속 시간) | `2.5` |
| `freq` | `0`=진행 중인 펄스 중지, `0.0`~`1.0`=정규화 주파수(`0`~`320 Hz` 매핑), `>1.0`=직접 지정 주파수(Hz) | `1.0` |
| `amplitude` | 정규화 진동 세기 (`0.0`~`1.0`) | `1.0` |
| `pulseEndTime` *(반환)* | 예상 진동 종료 시각(초 단위; 런타임·장치에 따라 부정확할 수 있음) | — |

## 주의할 점

- OpenXR 런타임과 컨트롤러에 따라 지원 주파수가 이산적으로 양자화되거나(예: Oculus Touch는 `160 Hz`·`320 Hz`) 요청 지속 시간·타이밍 준수도가 크게 다르므로 실험 전 실제 하드웨어에서 반드시 검증해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('Controllers')](PsychOpenXR-Controllers.md), [PsychOpenXR('GetInputState')](PsychOpenXR-GetInputState.md)</sub>
