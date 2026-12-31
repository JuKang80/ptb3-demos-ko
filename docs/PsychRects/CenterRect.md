# CenterRect — 사각형을 기준 사각형 정중앙으로 이동

> 📘 원문 번역본: [CenterRect — 원문 충실 번역](../../docs-full-ko/PsychRects/CenterRect.md)

첫 번째 사각형을 기준 사각형의 정중앙에 오도록 정수 오프셋만큼 평행 이동합니다. 이동된 사각형과 함께 실제로 이동한 가로·세로 픽셀량(`dh`, `dv`)도 반환받을 수 있습니다.

## 자주 쓰는 예시

```matlab
stimRect = [0, 0, 200, 200];
[centeredRect, offsetX, offsetY] = CenterRect(stimRect, windowRect);  % 화면 중앙 배치 및 이동량 조회
Screen('FillRect', window, [255, 255, 255], centeredRect);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 중앙에 배치할 대상 사각형 `[left, top, right, bottom]` | 필수 |
| `fixedRect` | 기준이 되는 사각형 (예: `windowRect`) | 필수 |

## 주의할 점

- 정수 오프셋으로 이동하므로 가로·세로 크기 차이가 홀수 픽셀이면 최대 0.5픽셀 반올림이 생깁니다.
- 사각형이 아닌 임의의 `(x, y)` 좌표 중심으로 옮기려면 `CenterRectOnPoint` 또는 부동소수점 정밀도의 `CenterRectOnPointd`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CenterRect](https://psychtoolbox.org/docs/CenterRect) · 확인: 2026-12-26 · 관련: [CenterRectOnPoint](CenterRectOnPoint.md), [CenterRectOnPointd](CenterRectOnPointd.md), [CenterRectArrayOnPoint](CenterRectArrayOnPoint.md), [AlignRect](AlignRect.md), [OffsetRect](OffsetRect.md)</sub>
