# AdjoinRect — 기준 사각형 바깥 변에 이어 붙이기

> 📘 원문 번역본: [AdjoinRect — 원문 충실 번역](../../docs-full-ko/PsychRects/AdjoinRect.md)

대상 사각형을 기준 사각형의 지정한 변 바깥쪽에 딱 맞닿도록 평행 이동합니다. 자극 옆에 라벨이나 비교 자극을 틈 없이 나란히 배치할 때 사용합니다.

## 자주 쓰는 예시

```matlab
baseRect = [100, 100, 300, 300];
labelRect = [0, 0, 120, 40];
rightLabelRect = AdjoinRect(labelRect, baseRect, RectRight);   % baseRect 오른쪽 바깥에 붙임
bottomLabelRect = AdjoinRect(labelRect, baseRect, RectBottom); % baseRect 아래쪽 바깥에 붙임
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 이동할 대상 사각형 `[left, top, right, bottom]` | 필수 |
| `fixedRect` | 위치 기준이 되는 고정 사각형 `[left, top, right, bottom]` | 필수 |
| `fixedSide` | 맞닿을 `fixedRect`의 변 (`RectLeft`, `RectRight`, `RectTop`, `RectBottom`) | 필수 |

## 주의할 점

- `fixedSide` 방향의 축만 이동하므로, 예를 들어 `RectRight`로 붙이면 가로 위치만 바뀌고 원래 `rect`의 세로 위치는 유지됩니다.
- 상수 `RectLeft`, `RectRight`, `RectTop`, `RectBottom` 외의 값을 넘기면 오류가 발생합니다.

---
<sub>출처: [psychtoolbox.org/docs/AdjoinRect](https://psychtoolbox.org/docs/AdjoinRect) · 확인: 2026-12-26 · 관련: [AlignRect](AlignRect.md), [OffsetRect](OffsetRect.md), [RectLeft](RectLeft.md), [RectRight](RectRight.md), [RectTop](RectTop.md), [RectBottom](RectBottom.md)</sub>
