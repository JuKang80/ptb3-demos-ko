# WrapString — 지정 글자 수에 맞춰 문자열 자동 줄바꿈

> 📘 원문 번역본: [WrapString — 원문 충실 번역](../../docs-full-ko/PsychOneliners/WrapString.md)

문자열의 일부 공백을 줄바꿈 문자(`'\n'`)로 바꾸어, 단어를 중간에 끊지 않으면서 각 줄이 지정한 최대 글자 수를 넘지 않도록 정리합니다.

## 자주 쓰는 예시

```matlab
message = '화면에 길게 표시할 실험 안내 문장을 최대 글자 수에 맞춰 자동으로 줄바꿈합니다.';
wrappedText = WrapString(message, 40);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `string` | 줄바꿈을 적용할 원본 문자열 | 필수 |
| `maxLineLength` | 한 줄의 최대 글자 수 | `74` |

## 주의할 점

- 단어 하나가 `maxLineLength`보다 길더라도 단어를 중간에서 강제로 쪼개지 않습니다.
- 픽셀 너비가 아니라 **글자 수(character count)** 기준으로 줄을 나누므로 가변폭 글꼴에서는 줄 길이가 고르지 않을 수 있으며, 픽셀 기준 정렬이 필요하면 `TextBounds`나 `DrawFormattedText`의 `wrapat` 인자를 함께 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/WrapString](https://psychtoolbox.org/docs/WrapString) · 확인: 2026-12-26 · 관련: [DrawFormattedText](../PsychBasic/DrawFormattedText.md), [TextBounds](../Screen/TextBounds.md), [DrawText](../Screen/DrawText.md)</sub>
