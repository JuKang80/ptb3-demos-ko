# Screen('GetWindowInfo') — 창 상태·타이밍·GPU 정보 조회

> 📘 원문 번역본: [Screen('GetWindowInfo') — 원문 충실 번역](../../docs-full-ko/Screen/GetWindowInfo.md)

온스크린 창 `windowPtr`의 내부 상태, `Flip`·수직 귀선 타이밍, OpenGL·GPU 사양, VRR 설정을 담은 구조체나 단일 상태 값을 반환합니다.

## 자주 쓰는 예시

```matlab
windowInfo = Screen('GetWindowInfo', window);         % 창의 전체 상태·타이밍·GPU 정보 구조체 조회
isAsyncActive = Screen('GetWindowInfo', window, 4);   % 비동기 Flip 진행 중 여부 확인 (1: 활성, 0: 비활성)
beamPosition = Screen('GetWindowInfo', window, 1);    % 현재 래스터빔 위치 조회 (미지원 시 -1)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 내부 상태와 타이밍 정보를 조회할 온스크린 창 핸들 | 생략 불가 |
| `infoType` | `0`: 전체 정보 구조체, `-1`: OpenGL 컨텍스트만 활성화, `1`: 래스터빔 위치, `2`: 윈도우 서버 정보, `3`: 저수준 윈도우 서버 설정 변경, `4`: 비동기 `Flip` 활성 여부, `5`/`6`: GPU 렌더링 시간 측정 시작/조기 정지, `7`: 컨텍스트 전환 없이 안전 정보만 조회, `8`: Linux X-Screen `modesetting-ddx` 여부(`1`), `9`: OpenXR 상호운용 구조체 | `0` |
| `auxArg1` | `infoType = 3`에서 저수준 윈도우 서버 설정 변경에 사용하는 보조 인자 | 생략 가능 |

`infoType = 0`·`7`이 반환하는 구조체에는 타이밍(`LastVBLTimeOfFlip`, `VBLCount`, `Beamposition`, `MissedDeadlines`, `FlipCount`, `GPULastFrameRenderTime`), 창·VRR(`GLVendor`, `GLRenderer`, `StereoMode`, `ImagingMode`, `VRRMode`), GPU 기능(`GPUCoreId`, `DisplayCoreId`, `BitsPerColorComponent`, `GLSupportsFBOUpToBpc` 등) 필드가 담깁니다.

## 주의할 점

- 기본 `infoType = 0`은 비동기 `Flip`이 활성 상태가 아니거나 이미징 파이프라인이 완전히 활성화된 경우에만 호출할 수 있습니다. 비동기 `Flip` 진행 여부를 안전하게 확인하려면 `infoType = 4`를 사용합니다.
- `infoType = 3`은 저수준 윈도우 서버 설정을 직접 바꾸므로 PTB 소스코드를 정확히 이해한 경우가 아니면 절대 사용하지 않습니다(`infoType = -1`도 전문가 전용입니다).
- GPU 렌더링 시간 측정(`infoType = 5` 시작 → `Flip`/`DrawingFinished` 또는 `infoType = 6` 정지)은 비동기적으로 수행되므로 정지 직후 `GPULastFrameRenderTime`이 `0`이면 나중에 `infoType = 0`으로 다시 조회합니다(미지원 GPU/OS에서는 항상 `0`).

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetWindowInfo](https://psychtoolbox.org/docs/Screen-GetWindowInfo) · 확인: 2026-12-23 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [NominalFrameRate](NominalFrameRate.md)</sub>
