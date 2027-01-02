# TextOffByOneBugTest — DrawText 1픽셀 밀림 버그 테스트

> 📘 원문 번역본: [TextOffByOneBugTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextOffByOneBugTest.md)

`Screen('DrawText')`에서 텍스트가 오른쪽으로 1픽셀 밀려 맨 오른쪽 픽셀이 잘리는 오프바이원(off-by-one) 버그와 경계 상자 오차를 점검하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
TextOffByOneBugTest;  % 공백 포함 초록 텍스트 위에 공백 없는 검은 텍스트를 겹쳐 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 공백을 붙인 초록색 텍스트를 먼저 그린 뒤 공백 없는 검은색 텍스트를 겹쳐 그려, 오른쪽 가장자리에 초록 픽셀이 남는지로 1픽셀 잘림 여부를 판별합니다.
- 내장 여백이 없는 Sloan 폰트에서 현상이 두드러지며, 경계 상자 측정 시 왼쪽 경계가 `0`이 아닌 `1`로 보고되는지도 함께 확인합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextOffByOneBugTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextOffByOneBugTest](https://psychtoolbox.org/docs/TextOffByOneBugTest) · 확인: 2026-12-26 · 관련: [Screen('DrawText')](../Screen/DrawText.md), [Screen('TextBounds')](../Screen/TextBounds.md), [TextBoundsTest](TextBoundsTest.md)</sub>
