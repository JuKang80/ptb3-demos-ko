# PsychVRHMD('HapticPulse') — VR 컨트롤러 햅틱 진동 펄스 실행

지정한 VR 컨트롤러에 지속 시간·정규화 주파수·진폭을 설정해 햅틱 진동 피드백을 실행하고 예상 종료 시각을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
global OVR;
pulseEndTime = PsychVRHMD('HapticPulse', hmd, OVR.ControllerType_RTouch, 0.2, 0.5, 0.8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `controllerType` | 진동을 출력할 컨트롤러 상수(`OVR.ControllerType_XXX`) | 필수 |
| `duration` | 펄스 지속 시간(초; 장치별 최대 한도 상이, 예: Oculus 최대 2.5초) | 장치 최대 지속 시간 |
| `freq` | 정규화 주파수(`0.0`~`1.0`; `0`은 진행 중 진동 중지 시도) | `1.0` |
| `amplitude` | 정규화 진동 세기(`0.0`~`1.0`) | `1.0` |

## 주의할 점

- 일부 컨트롤러는 최대치보다 짧은 `duration`을 지정하면 펄스가 끝날 때까지 호출이 차단(block)될 수 있으며, `info.hapticFeedbackSupported == 0`이면 아무 동작도 하지 않습니다.
- 세부 동작은 사용 중인 VR 드라이버(`PsychOculusVR1`, `PsychOpenXR` 등)와 하드웨어에 따라 다릅니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('GetInputState')](PsychVRHMD-GetInputState.md), [PsychVRHMD('GetInfo')](PsychVRHMD-GetInfo.md)</sub>
