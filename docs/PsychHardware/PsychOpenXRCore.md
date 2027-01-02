# PsychOpenXRCore — OpenXR 호환 XR 하드웨어 저수준 드라이버

OpenXR 1.x 호환 런타임이 지원하는 VR·AR·MR·XR 장치의 연결, 추적, 컨트롤러 입력, 햅틱, 렌더링 스왑체인을 제어하는 Psychtoolbox 저수준 드라이버입니다.

## 자주 쓰는 예시

```matlab
numDevices = PsychOpenXRCore('GetCount');
[openxrPtr, modelName] = PsychOpenXRCore('Open', 0);
[state, touch] = PsychOpenXRCore('GetTrackingState', openxrPtr);
PsychOpenXRCore('Close', openxrPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 하위 명령(`'Verbosity'`, `'GetCount'`, `'Open'`, `'Close'`, `'Controllers'`, `'ReferenceSpaceType'`, `'ViewType'`, `'View2DParameters'`, `'NeedLocateForProjectionLayers'`, `'PresenterThreadEnable'`, `'Start'`, `'Stop'`, `'GetTrackingState'`, `'GetInputState'`, `'HapticPulse'`, `'GetStaticRenderParameters'` 및 내부용 `'GetFovTextureSize'`, `'CreateAndStartSession'`, `'CreateRenderTextureChain'`, `'GetNextTextureHandle'`, `'PresentFrame'`, `'TimingSupport'`) | 필수 |
| `varargin` | 선택한 하위 명령에 필요한 장치 핸들·옵션·모드 등 추가 인자 | 명령별 기본값 |

## 주의할 점

- 일반 사용자 스크립트에서는 `PsychOpenXRCore`를 직접 호출하기보다 고수준 인터페이스인 `PsychVRHMD()`나 `PsychOpenXR()`를 통해 간접 사용하는 것이 표준입니다.
- `GetFovTextureSize`, `CreateAndStartSession`, `CreateRenderTextureChain`, `GetNextTextureHandle`, `PresentFrame`, `TimingSupport`는 주로 Psychtoolbox 내부 렌더링 파이프라인 전용 명령입니다.
- MIT 라이선스(Mario Kleiner, 2022-2026)로 배포되며, 실험적 Monado 타임스탬핑 구현을 위해 `nanopb`(zlib)와 Monado 파일 일부(BSL-1.0)가 정적으로 포함됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore](https://psychtoolbox.org/docs/PsychOpenXRCore) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOpenXRCore('Open')](PsychOpenXRCore-Open.md), [PsychOpenXRCore('Close')](PsychOpenXRCore-Close.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychOpenXRCore('GetInputState')](PsychOpenXRCore-GetInputState.md)</sub>
