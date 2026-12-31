# AlignRect — 기준 사각형의 변이나 중심에 정렬

> 📘 원문 번역본: [AlignRect — 원문 충실 번역](../../docs-full-ko/PsychRects/AlignRect.md)

대상 사각형의 특정 변이나 중심을 기준 사각형의 대응 위치에 맞춰 평행 이동합니다. 정렬 기준을 두 개 넘기면 첫 번째 기준을 적용한 뒤 두 번째 기준을 순서대로 적용합니다.

## 자주 쓰는 예시

```matlab
stimRect = [0, 0, 200, 100];
topCenterRect = AlignRect(stimRect, windowRect, 'center', 'top');     % 화면 가로 중앙·상단 정렬
bottomRightRect = AlignRect(stimRect, windowRect, 'right', 'bottom'); % 화면 우측 하단 정렬
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 정렬할 대상 사각형 `[left, top, right, bottom]` | 필수 |
| `fixedRect` | 정렬 기준 사각형 (예: `windowRect`) | 필수 |
| `side1` | 먼저 적용할 정렬 기준 (`'center'`, `'left'`, `'right'`, `'top'`, `'bottom'`) | 필수 |
| `side2` | `side1` 적용 후 추가로 적용할 두 번째 정렬 기준 (`side1`과 동일한 문자열) | 첫 번째 정렬만 수행 |

## 주의할 점

- `'center'`는 가로·세로 모두 중앙으로 맞춘 뒤 다음 기준을 덮어쓰므로, 가로 중앙·상단 정렬을 하려면 `side1`에 `'center'`, `side2`에 `'top'` 순서로 넣습니다.
- 하위 호환성을 위해 숫자 `1`~`5` 및 `RectLeft`, `RectRight`, `RectTop`, `RectBottom` 상수도 허용하지만, `'center'`에 해당하는 이름 상수는 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/AlignRect](https://psychtoolbox.org/docs/AlignRect) · 확인: 2026-12-26 · 관련: [AdjoinRect](AdjoinRect.md), [CenterRect](CenterRect.md), [RectLeft](RectLeft.md), [RectRight](RectRight.md), [RectTop](RectTop.md), [RectBottom](RectBottom.md)</sub>
