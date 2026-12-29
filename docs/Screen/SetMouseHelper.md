# Screen('SetMouseHelper') — SetMouse 내부 마우스 포인터 이동 보조 함수

> 📘 원문 번역본: [Screen('SetMouseHelper') — 원문 충실 번역](../../docs-full-ko/Screen/SetMouseHelper.md)

`SetMouse`가 내부적으로 호출해 마우스 포인터를 지정 좌표로 옮기는 저수준 보조 명령입니다. 지원하는 시스템(macOS)에서는 포인터를 마우스 입력으로부터 분리(detach)할 수도 있으며, 일반 실험 스크립트에서는 직접 호출하지 않고 상위 함수 `SetMouse`를 사용합니다.

## 자주 쓰는 예시

```matlab
SetMouse(centerX, centerY, window);                     % 일반 실험 코드에서는 SetMouse 사용 권장
Screen('SetMouseHelper', window, centerX, centerY);     % 내부 보조 명령 직접 호출 형식
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPntrOrScreenNumber` | 대상 창 핸들 또는 화면 번호 | 생략 불가 |
| `x`, `y` | 마우스 포인터를 옮길 목표 좌표 | 생략 불가 |
| `mouseIndex` | 대상 마우스 장치 인덱스 | 기본 포인터 장치 |
| `detachFromMouse` | 지원 시스템(macOS)에서 포인터를 마우스 입력에서 분리할지 지정 | 분리 설정 생략 |

## 주의할 점

- 공식 문서는 이 함수를 직접 호출하지 말고 상위 함수인 `SetMouse`를 사용하도록 안내합니다.
- `detachFromMouse` 기능은 지원하는 시스템(macOS)에서만 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SetMouseHelper](https://psychtoolbox.org/docs/Screen-SetMouseHelper) · 확인: 2026-12-26 · 관련: [SetMouse](../PsychBasic/SetMouse.md), [GetMouseHelper](GetMouseHelper.md)</sub>
