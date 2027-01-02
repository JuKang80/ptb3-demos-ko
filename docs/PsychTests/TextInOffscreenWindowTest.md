# TextInOffscreenWindowTest — 오프스크린·온스크린 텍스트 비교 테스트

> 📘 원문 번역본: [TextInOffscreenWindowTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextInOffscreenWindowTest.md)

오프스크린 창(`OpenOffscreenWindow`)에 그린 텍스트와 온스크린 창에 직접 그린 텍스트의 렌더링 결과를 나란히 비교하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
TextInOffscreenWindowTest;  % 오프스크린 창과 온스크린 창의 텍스트 출력 비교
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 텍스트를 오프스크린 창에 미리 그려 두고 복사할 때 색상, 안티앨리어싱, 위치 어긋남이 없는지 확인하는 용도입니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextInOffscreenWindowTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextInOffscreenWindowTest](https://psychtoolbox.org/docs/TextInOffscreenWindowTest) · 확인: 2026-12-26 · 관련: [Screen('OpenOffscreenWindow')](../Screen/OpenOffscreenWindow.md), [Screen('DrawText')](../Screen/DrawText.md), [TextBoundsTest](TextBoundsTest.md)</sub>
