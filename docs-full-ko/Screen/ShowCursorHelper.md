# Screen('ShowCursorHelper') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ShowCursorHelper
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ShowCursorHelper') — ShowCursor 내부 마우스 커서 표시 보조 함수](../../docs/Screen/ShowCursorHelper.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('ShowCursorHelper', screenIndex [, cursorshapeid][, mouseIndex]);
```

이 함수는 `ShowCursor`가 내부적으로 호출하는 보조 함수입니다. `Screen('ShowCursorHelper')`를 직접 호출하지 말고 대신 `ShowCursor`를 사용하세요.

마우스 포인터를 표시합니다. 선택적 인자 `'cursorshapeid'`를 지정하면 특정 커서 모양도 함께 선택합니다.

선택적 인자 `'mouseIndex'`를 지정하면 주어진 마스터 `mouseIndex` 장치에 대해 커서를 설정합니다(Linux 전용).

### 관련 항목 (See also)

[HideCursorHelper](HideCursorHelper.md)
