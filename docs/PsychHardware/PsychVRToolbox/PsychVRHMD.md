# PsychVRHMD — VR HMD 범용 상위 드라이버

OpenXR, Oculus, OpenHMD 등 서로 다른 VR 헤드마운트 디스플레이 드라이버의 공통 인터페이스를 하나로 통합해 이식성 있는 VR 실험 코드를 작성하게 해 주는 범용 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychVRHMD('AutoSetupHMD', 'Tracked3DVR', 'LowPersistence TimeWarp', 0);
[window, windowRect] = PsychImaging('OpenWindow', screenNumber);
state = PsychVRHMD('PrepareRender', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'AutoSetupHMD'`, `'PrepareRender'`, `'Start'`, `'Stop'`, `'GetInfo'`, `'GetInputState'`, `'HapticPulse'`, `'View2DParameters'`, `'Close'` 등 | 필수 |
| `basicTask` | `'AutoSetupHMD'` 작업 모드(`'Tracked3DVR'`, `'3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | `'DebugDisplay'`, `'Float16Display'`, `'ForceSize=WxH'`, `'Use2DViewsWhen3DStopped'`, `'TimingSupport'`, `'NoTimingSupport'`, `'TimingPrecisionIsCritical'`, `'TimeWarp'`, `'LowPersistence'`, `'ForbidMultiThreading'` 등 조합 | `''` |
| `basicQuality` | 품질과 연산량 균형(`0`~`1`) | `0` |
| `vendor` / `deviceIndex` | 특정 벤더 드라이버 또는 HMD 장치 인덱스 선택 | 첫 번째 지원 HMD 자동 선택 |

## 주의할 점

- 지원하는 HMD(에뮬레이션 포함)가 하나도 없으면 `AutoSetupHMD`가 빈 핸들 `[]`을 반환합니다.
- `'DebugDisplay'`는 온스크린 창에도 HMD 화면을 복제해 디버깅에 편리하지만 지연과 타이밍에 악영향을 주므로 실제 실험에서는 끕니다.
- `View2DParameters`는 OpenXR 드라이버에서 완전 지원되며 구형 Oculus·OpenHMD 드라이버에서는 무동작(NaN 반환)입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [PsychVRHMD('PrepareRender')](../PsychVRHMD-PrepareRender.md), [PsychVRHMD('GetInfo')](../PsychVRHMD-GetInfo.md), [PsychVRHMD('GetInputState')](../PsychVRHMD-GetInputState.md), [PsychVRHMD('Close')](../PsychVRHMD-Close.md), [PsychOpenXR](PsychOpenXR.md)</sub>
