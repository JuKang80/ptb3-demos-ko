# PsychOculusVR — Oculus VR 하드웨어 상위 드라이버 (구 v0.5 SDK)

Oculus v0.5 SDK 런타임 기반의 구형 Oculus Rift(DK1·DK2) 하드웨어를 제어하는 상위 드라이버로, `PsychVRHMD` 백엔드이자 Oculus 전용 기능을 직접 노출합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOculusVR('AutoSetupHMD', 'Tracked3DVR', 'LowPersistence FastResponse', 0);
[window, windowRect] = PsychImaging('OpenWindow', screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'AutoSetupHMD'`, `'Open'`, `'Close'`, `'SetAutoClose'`, `'IsOpen'`, `'GetInfo'`, `'Verbosity'`, `'Controllers'`, `'HapticPulse'` 등 | 필수 |
| `basicTask` | `'AutoSetupHMD'` 작업 모드(`'Tracked3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | `'LowPersistence'`, `'FastResponse'`, `'TimeWarp'`, `'TimingSupport'`, `'PerEyeFOV'`, `'ForceSize=WxH'` 키워드 | `''` |
| `basicQuality` | 품질과 연산량 균형(`0`=최저 부하 ~ `1`=최고 품질) | `0` |

## 주의할 점

- 다른 VR 헤드셋과의 이식성을 유지하려면 일반적으로 `PsychVRHMD`를 사용하고, 이 드라이버는 Oculus v0.5 전용 옵션이 필요할 때만 병행 호출합니다.
- 연결된 HMD가 없으면 개발·디버깅용 에뮬레이션 HMD를 열며, 클래식 드라이버는 전용 VR 컨트롤러·햅틱·플레이 영역 경계를 지원하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [OculusVR](OculusVR.md), [PsychVRHMD](PsychVRHMD.md), [PsychOculusVR1](PsychOculusVR1.md)</sub>
