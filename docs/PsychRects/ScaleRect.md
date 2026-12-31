# ScaleRect — 사각형의 좌표를 가로·세로 배율로 확대·축소

> 📘 원문 번역본: [ScaleRect — 원문 충실 번역](../../docs-full-ko/PsychRects/ScaleRect.md)

사각형의 좌우 좌표에 가로 배율, 상하 좌표에 세로 배율을 곱해 크기를 조정합니다. 여러 사각형을 `M×4` 행렬로 묶어 한 번에 배율 적용할 수도 있습니다.

## 자주 쓰는 예시

```matlab
baseRect = [0, 0, 100, 100];
scaledRect = ScaleRect(baseRect, 1.5, 2.0);          % [0, 0, 150, 200]
targetRect = CenterRectOnPointd(scaledRect, centerX, centerY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `r` | 배율을 적용할 단일 사각형 또는 `M×4` 사각형 행렬 | 필수 |
| `horizontalFactor` | `left`와 `right` 좌표에 곱할 가로 배율 | 필수 |
| `verticalFactor` | `top`과 `bottom` 좌표에 곱할 세로 배율 | 필수 |

## 주의할 점

- 각 좌표 값 자체에 배율을 곱하므로 원점 `(0, 0)`에서 떨어진 사각형에 적용하면 크기뿐 아니라 위치도 원점 기준으로 함께 이동합니다.
- 중심을 유지한 채 크기만 배율 조정하려면 `[0, 0, width, height]` 기준 사각형에 `ScaleRect`를 적용한 뒤 `CenterRectOnPointd`로 배치합니다.
- 배율이 아니라 고정 픽셀 수만큼 확장·축소하려면 `GrowRect` 또는 `InsetRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ScaleRect](https://psychtoolbox.org/docs/ScaleRect) · 확인: 2026-12-26 · 관련: [GrowRect](GrowRect.md), [InsetRect](InsetRect.md), [CenterRectOnPointd](CenterRectOnPointd.md)</sub>
