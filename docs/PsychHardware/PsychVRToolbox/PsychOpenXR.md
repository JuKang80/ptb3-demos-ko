# PsychOpenXR — OpenXR 지원 XR 하드웨어 상위 드라이버

표준 OpenXR 런타임(Monado, SteamVR, Oculus 등)을 통해 VR·AR·MR(XR) 헤드셋을 제어하는 상위 드라이버로, `PsychVRHMD`의 주 백엔드 역할을 합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOpenXR('AutoSetupHMD', 'Tracked3DVR', 'Use2DViewsWhen3DStopped', 0);
[window, windowRect] = PsychImaging('OpenWindow', screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'AutoSetupHMD'`, `'Open'`, `'Close'`, `'SetupRenderingParameters'`, `'View2DParameters'`, `'TrackingOriginType'`, `'Supported'`, `'Verbosity'` 등 | 필수 |
| `basicTask` | `'AutoSetupHMD'` 작업 모드(`'Tracked3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | `'ForceSize=WxH'`, `'Float16Display'`, `'Use2DViewsWhen3DStopped'`, `'2DViewDistMeters=N'`, `'TimingSupport'`, `'NoTimingSupport'`, `'ForbidMultiThreading'` 등 | `''` |
| `basicQuality` | 품질과 연산량 균형(`0`~`1`) | `0` |

## 주의할 점

- 컴퓨터당 XR 장치 1대만 지원하며 연결된 장치가 없으면 빈 핸들 `[]`을 반환합니다.
- OpenXR 1.0 독점 런타임들은 제시 타임스탬프 정확도가 떨어지므로, 연구 수준의 신뢰할 수 있는 타이밍·타임스탬핑이 필요하면 Linux + Monado metrics + Mesa Vulkan + AMD/Intel GPU 조합이 권장됩니다.
- Monado 외 런타임에서 `'TimingSupport'`를 쓰거나 `Flip`에 `tWhen`을 지정하면 멀티스레딩 우회 모드로 전환되어 최대 주사율이 절반 이하로 떨어질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [PsychVRHMD](PsychVRHMD.md), [PsychOpenXR('Supported')](../PsychOpenXR-Supported.md), [PsychOpenXR('SetupRenderingParameters')](../PsychOpenXR-SetupRenderingParameters.md), [PsychOpenXR('TrackingOriginType')](../PsychOpenXR-TrackingOriginType.md)</sub>
