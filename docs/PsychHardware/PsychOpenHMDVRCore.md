# PsychOpenHMDVRCore — OpenHMD 지원 VR 하드웨어 저수준 MEX 드라이버

Rift DK1·DK2·CV1, HTC Vive, PSVR 등 OpenHMD가 지원하는 VR 하드웨어를 제어하는 Psychtoolbox 저수준 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
numHMDs = PsychOpenHMDVRCore('GetCount');
[openhmdPtr, modelName] = PsychOpenHMDVRCore('Open', 0);
PsychOpenHMDVRCore('Start', openhmdPtr);
[state, touch] = PsychOpenHMDVRCore('GetTrackingState', openhmdPtr);
PsychOpenHMDVRCore('Stop', openhmdPtr);
PsychOpenHMDVRCore('Close', openhmdPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'Verbosity'`, `'GetCount'`, `'Open'`, `'Close'`, `'SetLowPersistence'`, `'Start'`, `'Stop'`, `'GetInputState'`, `'GetTrackingState'`, `'HapticPulse'`, `'GetStaticRenderParameters'`, `'GetEyePose'`, `'GetFovTextureSize'`, `'GetUndistortionParameters'`, `'GetCorrectionShaders'` 중 하나 | 필수 |
| `openhmdPtr` | `Open`으로 얻은 장치 핸들(`Verbosity`·`GetCount`·`Open` 제외 첫 인자) | 하위 명령별 상이 |

## 주의할 점

- Boost 1.0 라이선스의 OpenHMD 라이브러리 `0.3` 이상(`https://www.openhmd.net`)이 필요하며, 드라이버 자체는 MIT 라이선스(`help License.txt`)입니다.
- 일반 실험 스크립트에서는 저수준 `PsychOpenHMDVRCore` 대신 고수준 래퍼인 `PsychOpenHMDVR` 또는 `PsychVRHMD` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore](https://psychtoolbox.org/docs/PsychOpenHMDVRCore) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVRCore('Open')](PsychOpenHMDVRCore-Open.md), [PsychOpenHMDVRCore('GetTrackingState')](PsychOpenHMDVRCore-GetTrackingState.md), [PsychOpenHMDVRCore('Close')](PsychOpenHMDVRCore-Close.md)</sub>
