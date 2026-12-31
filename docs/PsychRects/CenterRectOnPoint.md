# CenterRectOnPoint — 사각형 중심을 지정 좌표로 이동 (정수 픽셀)

> 📘 원문 번역본: [CenterRectOnPoint — 원문 충실 번역](../../docs-full-ko/PsychRects/CenterRectOnPoint.md)

사각형의 중심이 지정한 `(x, y)` 좌표에 오도록 평행 이동하며, 결과를 정수 픽셀 위치로 반올림해 반환합니다. 다수의 사각형 행렬에 대한 벡터화 연산도 지원합니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenter(windowRect);
stimRect = [0, 0, 150, 150];
targetRect = CenterRectOnPoint(stimRect, centerX + 200, centerY);  % 화면 중심 오른쪽 200px에 배치
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 이동할 원본 사각형(단일 사각형 또는 사각형 행렬) | 필수 |
| `x`, `y` | 사각형 중심을 배치할 목표 가로·세로 좌표 | 필수 |

## 주의할 점

- 이동 전 중심 계산에 정수 반올림 함수인 `RectCenter`를 사용합니다.
- 부드러운 애니메이션이나 서브픽셀 정밀도 배치가 필요할 때는 반올림 오차가 없는 `CenterRectOnPointd`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CenterRectOnPoint](https://psychtoolbox.org/docs/CenterRectOnPoint) · 확인: 2026-12-26 · 관련: [CenterRectOnPointd](CenterRectOnPointd.md), [RectCenter](RectCenter.md), [CenterRect](CenterRect.md), [CenterRectArrayOnPoint](CenterRectArrayOnPoint.md), [OffsetRect](OffsetRect.md)</sub>
