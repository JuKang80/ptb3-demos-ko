# RectCenter — 사각형의 정수 중심 좌표 계산

> 📘 원문 번역본: [RectCenter — 원문 충실 번역](../../docs-full-ko/PsychRects/RectCenter.md)

사각형의 중심에 가장 가까운 정수 좌표 `[x, y]`를 반환합니다. 온스크린 창의 정중앙 좌표를 구할 때 가장 자주 쓰며, 여러 사각형 행렬에 대한 벡터화 입력도 지원합니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenter(windowRect);
[stimX, stimY] = RectCenter(stimRect);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 중심을 구할 단일 사각형 `[left, top, right, bottom]` 또는 `4×n`·`n×4` 사각형 행렬 | 필수 |

## 주의할 점

- 반드시 `[centerX, centerY]` 두 출력 인자로 받아야 하며, 출력 인자 개수가 2개가 아니면 오류가 발생합니다.
- 결과를 정수 좌표로 반올림(`round`)하므로 정확한 부동소수점 중심 좌표가 필요하면 `RectCenterd`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RectCenter](https://psychtoolbox.org/docs/RectCenter) · 확인: 2026-12-26 · 관련: [RectCenterd](RectCenterd.md), [CenterRectOnPoint](CenterRectOnPoint.md), [CenterRectOnPointd](CenterRectOnPointd.md), [RectSize](RectSize.md)</sub>
