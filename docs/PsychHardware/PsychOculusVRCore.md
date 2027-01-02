# PsychOculusVRCore — Oculus VR 하드웨어 저수준 MEX 드라이버

> 📘 원문 번역본: [PsychOculusVRCore — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore.md)

Oculus Rift DK1·DK2 등 클래식 Oculus VR 하드웨어를 제어하는 Psychtoolbox 저수준 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
numHMDs = PsychOculusVRCore('GetCount');
[oculusPtr, modelName] = PsychOculusVRCore('Open', 0);
PsychOculusVRCore('Start', oculusPtr);
state = PsychOculusVRCore('GetTrackingState', oculusPtr);
PsychOculusVRCore('Stop', oculusPtr);
PsychOculusVRCore('Close', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 사용자 명령(`'Verbosity'`, `'GetCount'`, `'Open'`, `'Close'`, `'GetHSWState'`, `'SetLowPersistence'`, `'SetDynamicPrediction'`, `'Start'`, `'Stop'`, `'GetTrackingState'`, `'GetStaticRenderParameters'`, `'StartRender'`, `'GetEyePose'`) 또는 내부 명령(`'GetFovTextureSize'`, `'GetUndistortionParameters'`, `'GetEyeTimewarpMatrices'`, `'EndFrameTiming'`, `'LatencyTester'`) | 필수 |
| `oculusPtr` | `Open`으로 얻은 장치 핸들(`Verbosity`·`GetCount`·`Open` 제외 첫 인자) | 하위 명령별 상이 |

## 주의할 점

- Oculus VR 런타임 `0.5.0.1`이 필요하며 드라이버 자체는 MIT 라이선스(`help License.txt`)입니다.
- 일반 실험 스크립트에서는 저수준 `PsychOculusVRCore` 대신 고수준 래퍼인 `PsychOculusVR` 또는 `PsychVRHMD` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore](https://psychtoolbox.org/docs/PsychOculusVRCore) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVRCore('Open')](PsychOculusVRCore-Open.md), [PsychOculusVRCore('StartRender')](PsychOculusVRCore-StartRender.md), [PsychOculusVRCore('Close')](PsychOculusVRCore-Close.md)</sub>
