# CenterRectOnPointd

- **원문 URL**: https://psychtoolbox.org/docs/CenterRectOnPointd
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 부동소수점 중심 이동 및 `CenterRectOnPoint`와의 차이)

## 개요

`CenterRectOnPointd`는 사각형(`rect`)의 중심이 지정한 `(x, y)` 좌표에 오도록 평행 이동하며, 정수 픽셀로 반올림하지 않고 부동소수점(floating point) 좌표를 그대로 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/CenterRectOnPointd.m`)

```matlab
newRect = CenterRectOnPointd(rect, x, y)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 이동할 원본 사각형(또는 사각형 행렬) |
| `x`, `y` | 입력 | 사각형 중심을 배치할 목표 가로·세로 좌표 |
| `newRect` | 반환 | 중심이 `(x, y)`에 맞춰진 부동소수점 좌표 사각형 |

## `CenterRectOnPoint`와의 차이

- 기능은 `CenterRectOnPoint`와 동일하지만, 중심 계산에 `RectCenterd`를 사용하며 결과를 정수 픽셀로 반올림하지 않습니다.
- `PsychRects` 색인에 따르면 벡터화(vectorized) 연산을 지원합니다.
- 부드러운 애니메이션 이동이나 서브픽셀 정밀도의 자극 배치(예: `Screen('DrawTexture')`, `Screen('FillOval')`)에서는 반올림 오차가 누적되지 않는 `CenterRectOnPointd`가 권장됩니다.

## 관련 함수

- `CenterRectOnPoint`, `RectCenter`, `RectCenterd`, `CenterRect`, `OffsetRect`
