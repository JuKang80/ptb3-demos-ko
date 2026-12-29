# Screen('HideCursorHelper') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-HideCursorHelper
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('HideCursorHelper') — HideCursor 내부 마우스 커서 숨김 보조 함수](../../docs/Screen/HideCursorHelper.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('HideCursorHelper', windowPntr [, mouseIndex]);
```

이 함수는 `HideCursor`가 내부적으로 호출하는 보조 함수(helper function)입니다. `Screen('HideCursorHelper')`를 직접 호출하지 말고 대신 `HideCursor`를 사용하십시오.

마우스 포인터를 숨깁니다.

### 관련 항목 (See also)

`ShowCursorHelper`
