# TextInitBugTest — DrawText 기본 폰트 초기화 버그 테스트

> 📘 원문 번역본: [TextInitBugTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextInitBugTest.md)

텍스트 폰트·크기 등 매개변수를 별도로 초기화하지 않고 `Screen('DrawText')`를 호출했을 때 충돌이나 기본 폰트 실패가 발생하지 않는지 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
TextInitBugTest;  % 텍스트 매개변수 미초기화 상태에서 DrawText 호출 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 텍스트 속성을 먼저 설정하지 않고 `Screen('DrawText')`를 호출할 때 `Screen`이 비정상 종료되던 회귀 버그를 점검합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextInitBugTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextInitBugTest](https://psychtoolbox.org/docs/TextInitBugTest) · 확인: 2026-12-26 · 관련: [Screen('DrawText')](../Screen/DrawText.md), [TextBugTest](TextBugTest.md), [TextToStuffColorMismatchTest](TextToStuffColorMismatchTest.md)</sub>
