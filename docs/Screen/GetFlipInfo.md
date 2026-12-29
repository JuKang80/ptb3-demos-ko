# Screen('GetFlipInfo') — 완료된 Flip 로그·상태 조회 (Linux 전용)

> 📘 원문 번역본: [Screen('GetFlipInfo') — 원문 충실 번역](../../docs-full-ko/Screen/GetFlipInfo.md)

Linux X11/GLX(오픈소스 드라이버) 및 Wayland(`presentation_feedback` 확장 지원) 환경에서 완료된 `Flip` 작업의 타임스탬프와 스왑 전략 정보를 기록·조회합니다.

## 자주 쓰는 예시

```matlab
Screen('GetFlipInfo', window, 1);               % Flip 완료 로깅 활성화
lastSwapId = Screen('GetFlipInfo', window, 0);  % 가장 최근 Flip 핸들 번호 조회
flipInfo = Screen('GetFlipInfo', window, 3);    % 큐에서 가장 오래된 완료 정보 구조체 꺼내기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 완료된 `Flip` 정보를 조회할 온스크린 창 핸들 | 생략 불가 |
| `infoType` | `0`: 최근 `Flip` 핸들 번호 조회, `1`: 로깅 켜기, `2`: 로깅 끄기, `3`: 큐의 가장 오래된 `info` 구조체 반환, `4`: Wayland Vulkan 내부 준비(직접 호출 금지), `5`: Wayland Vulkan 최근 프레젠트 시각 반환(불명 시 `0`) | `0` |
| `auxArg1` | 보조 선택 인자 | 생략 가능 |

`infoType = 3`이 반환하는 `info` 구조체에는 `OnsetTime`(시각적 자극 시작 시점), `OnsetVBLCount`(VBL 카운트), `SwapbuffersCount`(`infoType = 0` 핸들 번호에 대응), `SwapType`(GPU 스왑 전략), `BackendFeedbackString`(백엔드 추가 정보) 필드가 담깁니다.

## 주의할 점

- 오픈소스 그래픽 드라이버를 쓰는 Linux X11/GLX와 `presentation_feedback` 지원 Linux Wayland에서만 지원되며, 로깅은 기본적으로 꺼져 있어 `infoType = 1`로 직접 켜야 합니다.
- `info.SwapType`에 `'Pageflip'`이 포함된 경우(`'ImprecisePageflip'` 제외)만 타이밍과 타임스탬프 신뢰도가 높습니다. `'ImprecisePageflip'`이나 Wayland의 `'ImpreciseCopy'`는 자극 시작 타임스탬프 정밀도가 다소 떨어질 수 있습니다.
- `infoType = 4`는 Wayland Vulkan 백엔드 내부 사전 준비용이므로 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetFlipInfo](https://psychtoolbox.org/docs/Screen-GetFlipInfo) · 확인: 2026-12-24 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [NominalFrameRate](NominalFrameRate.md)</sub>
