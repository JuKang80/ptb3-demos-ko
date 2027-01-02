# TextBugTest — Texture 사용 후 DrawText 동작 테스트

> 📘 원문 번역본: [TextBugTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextBugTest.md)

`Screen('DrawTexture')` 등으로 Texture를 먼저 사용한 뒤 `Screen('DrawText')`가 정상적으로 그려지는지 확인하는 회귀 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
TextBugTest;  % 텍스트->텍스처 순서와 텍스처->텍스트 순서를 모두 실행해 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 과거 Texture를 그린 뒤 텍스트가 렌더링되지 않던 버그를 재현·검증하기 위한 테스트로, 정상 환경의 최신 PTB에서는 두 순서 모두 통과해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextBugTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextBugTest](https://psychtoolbox.org/docs/TextBugTest) · 확인: 2026-12-26 · 관련: [Screen('DrawText')](../Screen/DrawText.md), [Screen('DrawTexture')](../Screen/DrawTexture.md), [TextInitBugTest](TextInitBugTest.md)</sub>
