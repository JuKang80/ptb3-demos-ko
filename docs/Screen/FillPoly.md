# Screen('FillPoly') — 꼭짓점 목록으로 다각형 내부 채우기

> 📘 원문 번역본: [Screen('FillPoly') — 원문 충실 번역](../../docs-full-ko/Screen/FillPoly.md)

꼭짓점 좌표 행렬 `pointList`로 정의한 다각형의 내부를 `color`로 채워 그립니다.

## 자주 쓰는 예시

```matlab
trianglePoints = [centerX, centerY - 80; centerX - 70, centerY + 60; centerX + 70, centerY + 60];
Screen('FillPoly', window, [0 200 255], trianglePoints, 1);  % 볼록 다각형(isConvex=1) 채우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 다각형을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라, `[r g b]` 또는 `[r g b a]` 벡터) | 흰색 (`white`) |
| `pointList` | 꼭짓점 좌표 행렬 (각 행이 꼭짓점 하나의 `[x, y]` 좌표) | 생략 불가 |
| `isConvex` | 볼록 다각형이면 `1`, 오목 다각형이면 `0`으로 지정해 볼록성 검사를 생략하는 최적화 힌트 | 내부에서 판별 |

## 주의할 점

- 볼록 다각형은 비교적 빠르지만, 오목한 비자기교차 다각형은 30배 이상, 오목하며 자기교차하는 다각형은 2000배 이상 느립니다. 점이 많은 불규칙 다각형은 여러 볼록 다각형으로 미리 분할해 그리는 것이 안전합니다.
- 타이밍에 민감한 스크립트에서 다각형의 볼록 여부를 미리 알고 있다면 `isConvex`를 `1` 또는 `0`으로 명시해 내부 판별 비용을 줄일 수 있습니다.
- `pointList`는 각 행이 꼭짓점 하나를 나타내는 `N행 × 2열` 형태입니다(`DrawDots`·`DrawLines`의 `2행 × N열`과 행·열 방향이 다릅니다).

---
<sub>출처: [psychtoolbox.org/docs/Screen-FillPoly](https://psychtoolbox.org/docs/Screen-FillPoly) · 확인: 2026-12-23 · 관련: [FramePoly](FramePoly.md)</sub>
