# CenterRectArrayOnPoint — 사각형 묶음 전체를 특정 좌표 중심으로 이동

> 📘 원문 번역본: [CenterRectArrayOnPoint — 원문 충실 번역](../../docs-full-ko/PsychRects/CenterRectArrayOnPoint.md)

여러 사각형으로 이루어진 묶음 전체의 외접 경계 상자 중심이 지정한 `(x, y)` 좌표에 오도록 한꺼번에 이동합니다. 개별 사각형 사이의 상대적 배치는 그대로 유지됩니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenter(windowRect);
stimGroupRects = [0, 0, 80, 80; 120, 0, 200, 80];                      % 두 사각형 묶음 (2×4 행렬)
centeredGroup = CenterRectArrayOnPoint(stimGroupRects, centerX, centerY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rects` | 이동할 사각형 묶음 (`N×4` 행렬, 각 행이 `[left, top, right, bottom]`) | 필수 |
| `x`, `y` | 전체 경계 상자의 중심을 맞출 목표 가로·세로 좌표 | 필수 |

## 주의할 점

- 각 사각형을 모두 `(x, y)`에 겹쳐 놓지 않고, 전체 묶음을 감싸는 경계 상자의 중심을 `(x, y)`로 옮겨 상대 배치를 보존합니다.
- `rects`는 각 행이 하나의 사각형인 `N×4` 행렬 형태여야 합니다(`Screen` 다중 그리기용 `4×N` 열 형식과 전치 방향이 다릅니다).

---
<sub>출처: [psychtoolbox.org/docs/CenterRectArrayOnPoint](https://psychtoolbox.org/docs/CenterRectArrayOnPoint) · 확인: 2026-12-26 · 관련: [CenterRectOnPoint](CenterRectOnPoint.md), [CenterRectOnPointd](CenterRectOnPointd.md), [CenterRect](CenterRect.md), [OffsetRect](OffsetRect.md)</sub>
