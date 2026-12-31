# OffsetRect — 사각형을 지정한 (x, y)만큼 평행 이동

> 📘 원문 번역본: [OffsetRect — 원문 충실 번역](../../docs-full-ko/PsychRects/OffsetRect.md)

사각형을 가로 `x`, 세로 `y` 픽셀만큼 평행 이동한 새 사각형을 반환합니다. 여러 사각형을 한 번에 같은 거리만큼 옮기거나, 한 사각형을 여러 위치로 복제 이동하는 벡터화 연산도 지원합니다.

## 자주 쓰는 예시

```matlab
baseRect = [0, 0, 100, 100];
shiftedRect = OffsetRect(baseRect, 200, 150);        % 오른쪽 200px, 아래쪽 150px 이동
multiRects = OffsetRect(baseRect, [0; 150; 300], [0; 0; 0]);  % 열 벡터로 3개 위치에 복제 이동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oldRect` | 이동할 단일 사각형 또는 여러 사각형이 담긴 행렬 | 필수 |
| `x` | 가로 이동량 (스칼라 또는 `n×1` 열 벡터) | 필수 |
| `y` | 세로 이동량 (스칼라 또는 `n×1` 열 벡터) | 필수 |

## 주의할 점

- 하나의 사각형을 `n`개 위치로 복제 이동할 때 `x`와 `y`는 길이가 같은 **열 벡터**(`n×1`)여야 하며, 행 벡터를 넘기면 오류가 발생합니다.
- 여러 사각형 행렬(`oldRect`)에 스칼라 `(x, y)`를 넘기면 모든 사각형에 동일한 오프셋이 한 번에 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/OffsetRect](https://psychtoolbox.org/docs/OffsetRect) · 확인: 2026-12-26 · 관련: [CenterRect](CenterRect.md), [CenterRectOnPoint](CenterRectOnPoint.md), [CenterRectOnPointd](CenterRectOnPointd.md), [CenterRectArrayOnPoint](CenterRectArrayOnPoint.md), [AdjoinRect](AdjoinRect.md)</sub>
