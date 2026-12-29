# Screen('HideCursorHelper') — HideCursor 내부 마우스 커서 숨김 보조 함수

> 📘 원문 번역본: [Screen('HideCursorHelper') — 원문 충실 번역](../../docs-full-ko/Screen/HideCursorHelper.md)

`HideCursor`가 내부적으로 호출해 마우스 포인터를 숨기는 저수준 보조 명령입니다. 일반 실험 스크립트에서는 직접 호출하지 않고 상위 함수 `HideCursor`를 사용합니다.

## 자주 쓰는 예시

```matlab
HideCursor(window);                     % 일반 실험 코드에서는 HideCursor 사용 권장
Screen('HideCursorHelper', window);     % 내부 보조 명령 직접 호출 형식
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPntr` | 마우스 포인터를 숨길 대상 창 또는 화면 지정자 | 생략 불가 |
| `mouseIndex` | 숨길 대상 마우스 장치 인덱스 | 기본 포인터 장치 |

## 주의할 점

- 공식 문서는 이 함수를 직접 호출하지 말고 상위 함수인 `HideCursor`를 사용하도록 안내합니다.
- 숨긴 커서를 다시 표시할 때도 `Screen('ShowCursorHelper')` 대신 `ShowCursor`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-HideCursorHelper](https://psychtoolbox.org/docs/Screen-HideCursorHelper) · 확인: 2026-12-26 · 관련: [ShowCursorHelper](ShowCursorHelper.md), [HideCursor](../PsychBasic/HideCursor.md)</sub>
