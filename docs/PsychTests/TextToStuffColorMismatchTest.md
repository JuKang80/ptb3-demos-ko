# TextToStuffColorMismatchTest — 텍스트 색상 일치 테스트

> 📘 원문 번역본: [TextToStuffColorMismatchTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextToStuffColorMismatchTest.md)

`Screen('DrawText')`로 지정한 색상이 실제 화면에 정확히 동일한 픽셀 색상으로 렌더링되는지 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
TextToStuffColorMismatchTest;  % 요청 색상과 실제 렌더링된 텍스트 색상 일치 여부 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자를 받지 않는 테스트 함수 | — |

## 주의할 점

- 과거 macOS 구형 CoreText 렌더러의 색상 불일치 버그를 점검하기 위해 만들어졌으며, 현재는 기본 OS 독립 플러그인 텍스트 렌더러의 색상 정확도를 검증합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextToStuffColorMismatchTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextToStuffColorMismatchTest](https://psychtoolbox.org/docs/TextToStuffColorMismatchTest) · 확인: 2026-12-26 · 관련: [Screen('DrawText')](../Screen/DrawText.md), [TextBugTest](TextBugTest.md), [TextInitBugTest](TextInitBugTest.md)</sub>
