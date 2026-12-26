# CenterRectOnPoint

- **원문 URL**: https://psychtoolbox.org/docs/CenterRectOnPoint
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정수 픽셀 반올림 중심 이동 및 벡터화 지원)

## 개요

`CenterRectOnPoint`는 사각형(`rect`)의 중심이 지정한 `(x, y)` 좌표에 오도록 평행 이동하며, 결과를 정수 픽셀 위치로 반올림해 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/CenterRectOnPoint.m`)

```matlab
newRect = CenterRectOnPoint(rect, x, y)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 이동할 원본 사각형(또는 사각형 행렬) |
| `x`, `y` | 입력 | 사각형 중심을 배치할 목표 가로·세로 좌표 |
| `newRect` | 반환 | 중심이 `(x, y)`에 맞춰지고 정수 위치로 반올림된 새 사각형 |

## 동작 및 주의사항

- 이동 전 사각형의 중심 계산에는 `RectCenter`가 사용됩니다.
- `PsychRects` 색인에 따르면 다수의 입력에 대한 벡터화(vectorized) 연산을 지원합니다.
- 소수점(서브픽셀) 정밀도가 필요해 정수 반올림을 피해야 하는 경우에는 부동소수점 버전인 `CenterRectOnPointd`를 사용합니다.

## 관련 함수

- `CenterRectOnPointd`, `RectCenter`, `CenterRect`, `CenterRectArrayOnPoint`, `OffsetRect`
