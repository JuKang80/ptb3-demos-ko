# CenterRectOnPointd — 사각형 중심을 지정 좌표로 이동 (부동소수점)

> 📘 원문 번역본: [CenterRectOnPointd — 원문 충실 번역](../../docs-full-ko/PsychRects/CenterRectOnPointd.md)

사각형의 중심이 지정한 `(x, y)` 좌표에 오도록 평행 이동하며, 정수 반올림 없이 부동소수점 좌표를 그대로 반환합니다. 다수의 사각형 행렬에 대한 벡터화 연산도 지원합니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenterd(windowRect);
stimRect = [0, 0, 150, 150];
targetRect = CenterRectOnPointd(stimRect, centerX + 12.5, centerY);  % 서브픽셀 좌표로 중심 배치
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 이동할 원본 사각형(단일 사각형 또는 사각형 행렬) | 필수 |
| `x`, `y` | 사각형 중심을 배치할 목표 가로·세로 좌표 | 필수 |

## 주의할 점

- `CenterRectOnPoint`와 기능은 같지만 중심 계산에 `RectCenterd`를 사용하고 결과를 정수로 반올림하지 않습니다.
- 매 프레임 미세하게 움직이는 애니메이션이나 `Screen('DrawTexture')`, `Screen('FillOval')`의 서브픽셀 배치에서는 반올림 오차 누적을 막기 위해 `CenterRectOnPointd`를 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/CenterRectOnPointd](https://psychtoolbox.org/docs/CenterRectOnPointd) · 확인: 2026-12-26 · 관련: [CenterRectOnPoint](CenterRectOnPoint.md), [RectCenter](RectCenter.md), [RectCenterd](RectCenterd.md), [CenterRect](CenterRect.md), [OffsetRect](OffsetRect.md)</sub>
