# HideCursor — 화면의 마우스 커서 숨기기

> 📘 원문 번역본: [HideCursor — 원문 충실 번역](../../docs-full-ko/PsychBasic/HideCursor.md)

지정한 화면이나 온스크린 창과 연결된 마우스 커서를 숨깁니다. 실험 중 커서가 자극을 가리지 않게 할 때 창을 연 직후 호출합니다.

## 자주 쓰는 예시

```matlab
[window, windowRect] = Screen('OpenWindow', screenNumber);
HideCursor(window);                             % 열린 창과 연결된 마우스 커서 숨기기
ShowCursor(window);                             % 실험 종료 전 커서 다시 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenidOrWindow` | 커서를 숨길 대상 화면 번호 또는 온스크린 창 핸들 | `0` (Linux/X11은 화면 0만, macOS·Windows는 모든 화면) |
| `mouseid` | Linux/X11에서 여러 마우스 커서 중 숨길 커서 지정 (다른 OS에서는 조용히 무시) | 기본 마우스 커서 |

## 주의할 점

- 반드시 `Screen('OpenWindow')` 또는 `PsychImaging('OpenWindow')`로 온스크린 창을 연 **이후**에 호출해야 합니다. 열린 온스크린 창이 없거나 커서가 다른 앱 창 위에 놓여 있으면 효과가 없을 수 있습니다.
- `screenidOrWindow`를 생략하면 OS마다 적용 범위가 다르므로(Linux/X11은 화면 `0`만, macOS·Windows는 모든 화면), 크로스 플랫폼 호환성을 위해 창 핸들이나 화면 번호를 명시합니다.

---
<sub>출처: [psychtoolbox.org/docs/HideCursor](https://psychtoolbox.org/docs/HideCursor) · 확인: 2026-12-25 · 관련: [ShowCursor](ShowCursor.md), [SetMouse](SetMouse.md), [OpenWindow](../Screen/OpenWindow.md), [PsychImaging](../PsychImaging.md)</sub>
