# PsychOpenXRCore('HapticPulse') — 컨트롤러 햅틱 펄스 요청

OpenXR 장치에 연결된 컨트롤러에 지정한 지속 시간·주파수·진폭의 진동(햅틱 피드백) 펄스를 요청합니다.

## 자주 쓰는 예시

```matlab
pulseEndTime = PsychOpenXRCore('HapticPulse', openxrPtr, OVR.ControllerType_RTouch, 0.2, 160, 0.8);
PsychOpenXRCore('HapticPulse', openxrPtr, OVR.ControllerType_RTouch, 0, 0);   % 진행 중인 펄스 중지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `controllerType` | 진동을 보낼 대상 컨트롤러(`OVR.ControllerType_*` 상수) | 필수 |
| `duration` | 펄스 지속 시간(초; `0`은 런타임·하드웨어 최소 지속 시간, 보통 약 `0.1`초) | `2.5` |
| `freq` | 진동 주파수(`0`=즉시 중지, `0 < freq <= 1`=0~320 Hz 정규화, `freq > 1`=Hz 직접 지정) | `XR_FREQUENCY_UNSPECIFIED`(런타임 자동 선택) |
| `amplitude` | 정규화된 진동 세기(`0.0`~`1.0`) | `1.0` |
| `pulseEndTime` *(반환)* | 호출 시점에 추정한 펄스 종료 절대 시간(초) | — |

## 주의할 점

- 함수는 즉시 반환하지만 실제 진동 시작 시점은 런타임에 따라 지연될 수 있습니다(예: Windows Oculus 런타임은 다음 `Screen('Flip')` 시점에 시작).
- 런타임과 하드웨어에 따라 최대 지속 시간(예: Windows Oculus 터치 2.5초)이나 지원 주파수(예: CV-1 160/320 Hz, Rift S 160/500 Hz)로 값이 제한·양자화될 수 있으며, 타이밍 정밀도도 시스템마다 다릅니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-HapticPulse](https://psychtoolbox.org/docs/PsychOpenXRCore-HapticPulse) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Controllers')](PsychOpenXRCore-Controllers.md), [PsychOpenXRCore('GetInputState')](PsychOpenXRCore-GetInputState.md), [PsychVRHMD('HapticPulse')](PsychVRHMD-HapticPulse.md)</sub>
