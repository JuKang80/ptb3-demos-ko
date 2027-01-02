# PsychImaging — GPU 이미지 처리 파이프라인 설정

기하 보정, 색 보정, 스테레오 출력, Retina 해상도, 가변 주사율(VRR) 등 Psychtoolbox GPU 이미지 처리 파이프라인의 표준 기능을 단계별로 구성해 온스크린 창을 여는 함수입니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseRetinaResolution');
PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'SimpleGamma');
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, 0.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'PrepareConfiguration'`, `'AddTask'`, `'OpenWindow'` 등 파이프라인 제어 명령 | 필수 |
| `whichChannel` | `'AddTask'` 적용 채널(`'General'`, `'AllViews'`, `'LeftView'`, `'RightView'`, `'Compositor'`, `'FinalFormatting'`, `'Finalizer'`) | `'AddTask'` 시 필수 |
| `whichTask` | 추가할 처리 태스크 이름(`'UseRetinaResolution'`, `'UseFineGrainedTiming'`, `'DisplayColorCorrection'`, `'UseVirtualFramebuffer'`, 스테레오 태스크 등) | `'AddTask'` 시 필수 |
| `param...` | 선택한 태스크 또는 `'OpenWindow'`에 전달할 추가 인자 | 태스크별 기본값 |

## 주의할 점

- 반드시 `PrepareConfiguration` → `AddTask` → `OpenWindow` 순서로 호출해야 추가한 태스크가 창에 적용됩니다.
- `UseRetinaResolution`을 비전체화면 창과 함께 쓰면 반환되는 `windowRect` 크기가 요청한 사각형과 달라질 수 있으므로 좌표 계산 시 반환값을 기준으로 삼습니다.
- `UseFineGrainedTiming`은 시스템이 VRR을 지원하지 않으면 `OpenWindow`가 실패하며, 표준 태스크로 다루기 어려운 특수 처리는 저수준 `Screen('HookFunction', ...)`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychImaging](https://psychtoolbox.org/docs/PsychImaging) · 확인: 2026-12-22 · 관련: [OpenWindow](Screen/OpenWindow.md), [HookFunction](Screen/HookFunction.md), [PsychColorCorrection](PsychGLImageProcessing/PsychColorCorrection.md), [SyncTrouble](SyncTrouble.md)</sub>
