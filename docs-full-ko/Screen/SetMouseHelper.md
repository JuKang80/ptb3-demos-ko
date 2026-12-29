# Screen('SetMouseHelper') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-SetMouseHelper
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('SetMouseHelper') — SetMouse 내부 마우스 포인터 이동 보조 함수](../../docs/Screen/SetMouseHelper.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('SetMouseHelper', windowPntrOrScreenNumber, x, y [, mouseIndex][, detachFromMouse]);
```

이 함수는 `SetMouse`가 내부적으로 호출하는 보조 함수(helper function)입니다. `Screen('SetMouseHelper')`를 직접 호출하지 말고 대신 `SetMouse`를 사용하십시오.

마우스 포인터를 이동하며, 지원하는 시스템(현재 OSX)에서는 포인터를 마우스로부터 분리(detach)할 수도 있습니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
