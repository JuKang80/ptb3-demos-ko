# SetMouse — 마우스 커서 위치 이동

> 📘 원문 번역본: [SetMouse — 원문 충실 번역](../../docs-full-ko/PsychBasic/SetMouse.md)

지정한 `(x, y)` 좌표로 마우스 커서를 옮깁니다. 화면 번호나 온스크린 창을 함께 넘기면 해당 화면 또는 창 기준 좌표로 커서를 배치합니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenter(windowRect);
SetMouse(centerX, centerY, window);             % 온스크린 창 중앙으로 커서 이동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x`, `y` | 커서를 옮길 가로·세로 픽셀 좌표 | 필수 |
| `windowPtrOrScreenNumber` | 좌표 기준이 될 온스크린 창 핸들 또는 화면 번호 | 메인 화면(Screen 0) 원점 기준 전역 좌표 |
| `mouseid` | 옮길 커서 ID (Linux X11 다중 커서 환경 전용, macOS·Windows에서는 무시) | 기본 커서 |
| `detachFromMouse` | macOS 전용 커서 분리 여부 (`1`: 마우스 움직임과 분리해 `SetMouse`로만 이동, Linux·Windows에서는 무시) | `0` (일반 마우스 연동) |

## 주의할 점

- **macOS Retina 및 좌표 기준**: 화면 번호를 주면 해당 화면 원점 기준, 온스크린 창을 주면 그 창이 표시된 화면 원점 기준 로컬 좌표로 동작합니다. macOS 하위 호환 모드에서 Retina 디스플레이를 올바르게 처리하려면 온스크린 창 핸들을 전달합니다.
- **Linux Wayland 제약**: 일부 Wayland GUI([pointer-warp-v1](https://wayland.app/protocols/pointer-warp-v1#wp_pointer_warp_v1) 지원 환경)에서만 동작하며, 미지원 환경에서는 경고가 출력됩니다. 지원하는 경우에도 보통 온스크린 창에 포인터 포커스가 있을 때만 반영되며 `(x, y)`는 화면이 아닌 **온스크린 창 기준 로컬 좌표**로 해석됩니다.
- `SetMouse` 호출 직후 `GetMouse`가 새 좌표를 보고하기까지의 지연 시간은 보장되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/SetMouse](https://psychtoolbox.org/docs/SetMouse) · 확인: 2026-12-23 · 관련: [GetMouse](GetMouse.md), [GetClicks](GetClicks.md), [ShowCursor](ShowCursor.md), [HideCursor](HideCursor.md)</sub>
