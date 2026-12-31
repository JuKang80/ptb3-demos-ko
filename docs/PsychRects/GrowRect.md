# GrowRect — 사각형의 네 변을 지정 픽셀만큼 바깥으로 확장

> 📘 원문 번역본: [GrowRect — 원문 충실 번역](../../docs-full-ko/PsychRects/GrowRect.md)

사각형의 좌우 변을 `horizontalPixels`, 상하 변을 `verticalPixels`만큼 바깥쪽으로 넓힙니다. `M×4` 행렬을 넘기면 여러 사각형을 한 번에 확장할 수 있습니다.

## 자주 쓰는 예시

```matlab
stimRect = [100, 100, 300, 200];
paddedRect = GrowRect(stimRect, 20, 10);             % 좌우 20px, 상하 10px 확장 (너비 +40, 높이 +20)
shrunkRect = GrowRect(stimRect, -10, -10);           % 음수 전달로 사방 10px 축소
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `r` | 크기를 바꿀 사각형 (`1×4` 또는 여러 사각형을 쌓은 `M×4` 행렬) | 필수 |
| `horizontalPixels` | 좌우로 넓힐 픽셀 수 (`left`에서 빼고 `right`에 더함) | 필수 |
| `verticalPixels` | 상하로 넓힐 픽셀 수 (`top`에서 빼고 `bottom`에 더함) | 필수 |

## 주의할 점

- 양쪽 변에 각각 더해지므로 전체 너비는 `2 * horizontalPixels`, 전체 높이는 `2 * verticalPixels`만큼 늘어납니다.
- 음수 값을 넣어 축소할 때 결과 사각형이 유효한지(`left < right`, `top < bottom`) 검사하지 않으므로, 과도하게 줄인 뒤에는 `IsEmptyRect`로 확인하는 편이 안전합니다.
- 축소가 주 목적이라면 부호가 반대인 `InsetRect`를, 배율 확대·축소는 `ScaleRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GrowRect](https://psychtoolbox.org/docs/GrowRect) · 확인: 2026-12-26 · 관련: [InsetRect](InsetRect.md), [ScaleRect](ScaleRect.md), [IsEmptyRect](IsEmptyRect.md)</sub>
