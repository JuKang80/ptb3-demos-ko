# ArrangeRects — 여러 사각형을 창 안에 격자로 자동 배치

> 📘 원문 번역본: [ArrangeRects — 원문 충실 번역](../../docs-full-ko/PsychRects/ArrangeRects.md)

지정한 창 영역 안에 주어진 종횡비의 객체 `n`개가 균형 있게 들어가도록 연속된 `n`개의 사각형 배열을 계산합니다. 반환 행렬의 각 행이 하나의 사각형(`[left, top, right, bottom]`)입니다.

## 자주 쓰는 예시

```matlab
cardRatioRect = [0, 0, 120, 160];                                 % 카드 종횡비(3:4) 지정
cellRects = ArrangeRects(6, cardRatioRect, windowRect);           % 6개 셀을 좌→우로 배치
firstCellRect = cellRects(1, :);                                  % 첫 번째 셀 사각형 추출
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 배치할 객체(셀)의 개수 | 필수 |
| `objectRect` | 각 객체의 가로·세로 비율을 나타낼 기준 사각형 | 필수 |
| `windowRect` | 전체 격자가 들어갈 대상 창 사각형 | 필수 |
| `rightToLeft` | `0`이 아니면 오른쪽에서 왼쪽 순서로 셀 배치 | `0` (왼쪽에서 오른쪽 순서) |

## 주의할 점

- 계산 결과는 `objectRect`의 **가로·세로 비율**에만 의존하며, `objectRect`의 절대 크기나 위치에는 영향을 받지 않습니다.
- 반환되는 `cellRects`는 `n×4` 행렬이므로 `Screen('FillRect', window, color, cellRects')`처럼 전치(`'`)해 넘겨야 여러 사각형을 한 번에 그릴 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/ArrangeRects](https://psychtoolbox.org/docs/ArrangeRects) · 확인: 2026-12-26 · 관련: [CenterRect](CenterRect.md), [AlignRect](AlignRect.md), [SetRect](SetRect.md)</sub>
