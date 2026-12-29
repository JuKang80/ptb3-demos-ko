# Screen('TextBounds') — 텍스트 픽셀 경계 사각형 및 치수 계산

> 📘 원문 번역본: [Screen('TextBounds') — 원문 충실 번역](../../docs-full-ko/Screen/TextBounds.md)

지정한 창 `windowPtr`에 `text` 문자열을 그릴 때 차지하는 픽셀 단위 경계 사각형과 높이·수평 전진 폭을 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
[normBoundsRect, offsetBoundsRect] = Screen('TextBounds', window, 'Press Space');
[normBoundsRect, ~, textHeight, xAdvance] = Screen('TextBounds', window, 'Hello', centerX, centerY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 크기를 계산할 대상 창 핸들 | 생략 불가 |
| `text` | 크기를 측정할 텍스트 문자열 (`Screen('DrawText')` 허용 형식) | 생략 불가 |
| `x`, `y` | 텍스트 기준 위치 좌표 (`Screen('DrawText')` 규칙 참고) | 현재 텍스트 커서 위치 기준 |
| `yPositionIsBaseline` | `y` 좌표를 기준선(baseline)으로 해석할지 여부 (`Screen('DrawText')` 참고) | 기본 배치 기준 사용 |
| `swapTextDirection` | 텍스트 그리기 방향 반전 여부 (`Screen('DrawText')` 참고) | 기본 방향 사용 |

반환값 `[normBoundsRect, offsetBoundsRect, textHeight, xAdvance]`는 각각 텍스트 크기를 픽셀 단위로 정의하는 사각형, 현재 커서 위치에 그렸을 때 원점으로부터의 경계 오프셋, 문자열 높이, 문자열을 그린 뒤의 수평 전진 폭입니다.

## 주의할 점

- 완벽한 경계 사각형을 반환하는 것은 기본 고품질 텍스트 렌더러뿐입니다. Windows·Linux의 저품질 고속 렌더러는 디센더(descender, 기준선 아래로 내려가는 글자 획)를 반영하지 않아 일부가 경계 사각형 밖으로 벗어납니다.
- 현재 텍스트 렌더러가 해당 측정을 지원하지 않으면 `textHeight`와 `xAdvance`는 `0`을 반환할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextBounds](https://psychtoolbox.org/docs/Screen-TextBounds) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextSize](TextSize.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [TextColor](TextColor.md), [TextBackgroundColor](TextBackgroundColor.md)</sub>
