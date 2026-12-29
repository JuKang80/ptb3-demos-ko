# Screen('ShowCursorHelper') — ShowCursor 내부 마우스 커서 표시 보조 함수

> 📘 원문 번역본: [Screen('ShowCursorHelper') — 원문 충실 번역](../../docs-full-ko/Screen/ShowCursorHelper.md)

`ShowCursor`가 내부적으로 호출해 숨겨진 마우스 포인터를 다시 표시하는 저수준 보조 명령입니다. 일반 실험 스크립트에서는 직접 호출하지 않고 상위 함수 `ShowCursor`를 사용합니다.

## 자주 쓰는 예시

```matlab
ShowCursor('Arrow', window);                   % 일반 실험 코드에서는 ShowCursor 사용 권장
Screen('ShowCursorHelper', screenNumber);      % 내부 보조 명령 직접 호출 형식
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenIndex` | 마우스 포인터를 표시할 대상 화면 인덱스 | 생략 불가 |
| `cursorshapeid` | 커서를 표시하면서 함께 지정할 커서 모양 | 기본 커서 모양 |
| `mouseIndex` | 커서를 설정할 마스터 마우스 장치 인덱스 (Linux 전용) | 기본 포인터 장치 |

## 주의할 점

- 공식 문서는 이 함수를 직접 호출하지 말고 상위 함수인 `ShowCursor`를 사용하도록 안내합니다.
- `mouseIndex`를 이용한 마스터 장치별 커서 설정은 Linux 환경에서만 지원합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ShowCursorHelper](https://psychtoolbox.org/docs/Screen-ShowCursorHelper) · 확인: 2026-12-26 · 관련: [HideCursorHelper](HideCursorHelper.md), [ShowCursor](../PsychBasic/ShowCursor.md)</sub>
