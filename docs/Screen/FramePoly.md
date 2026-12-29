# Screen('FramePoly') — 꼭짓점 목록으로 다각형 테두리 그리기

> 📘 원문 번역본: [Screen('FramePoly') — 원문 충실 번역](../../docs-full-ko/Screen/FramePoly.md)

꼭짓점 좌표 행렬 `pointList`로 정의한 다각형의 외곽선을 `color`로 그립니다.

## 자주 쓰는 예시

```matlab
trianglePoints = [centerX, centerY - 80; centerX - 70, centerY + 60; centerX + 70, centerY + 60];
Screen('FramePoly', window, [255 255 255], trianglePoints, 2);  % 삼각형 테두리 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 다각형 외곽선을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라 또는 `[r g b a]` 벡터) | 흰색 (`white`) |
| `pointList` | 꼭짓점 좌표 행렬 (각 행이 꼭짓점 하나의 `[x, y]` 좌표) | 생략 불가 |
| `penWidth` | 외곽선 선 두께 | 기본 두께 |

## 주의할 점

- `pointList`는 각 행이 꼭짓점 하나를 나타내는 `N행 × 2열` 형태입니다(`DrawLines`·`DrawDots`의 `2행 × N열`과 행·열 방향이 다릅니다).
- `penWidth`는 시그니처에 선택 인자로 포함되어 있지만 공식 문서 본문에 기본값과 세부 동작 설명이 따로 기재되어 있지 않습니다.
- 다각형 내부를 채우려면 `Screen('FillPoly')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FramePoly](https://psychtoolbox.org/docs/Screen-FramePoly) · 확인: 2026-12-23 · 관련: [FillPoly](FillPoly.md)</sub>
