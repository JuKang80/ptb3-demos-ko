# RectCenterd

- **원문 URL**: https://psychtoolbox.org/docs/RectCenterd
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 부동소수점 중심 좌표 반환 및 `RectCenter`와의 차이)

## 개요

`RectCenterd`는 사각형(`rect`)의 정확한 중심 좌표 `[x, y]`를 정수 반올림 없이 부동소수점 값 그대로 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectCenterd.m`)

```matlab
[x, y] = RectCenterd(rect);
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 중심을 구할 사각형(또는 사각형 행렬) |
| `x`, `y` | 반환 | 반올림되지 않은 정확한 사각형 중심 가로·세로 좌표 |

## `RectCenter`와의 차이

- 동작은 `RectCenter`와 동일하지만 결과를 정수 좌표로 반올림하지 않습니다.
- `PsychRects` 색인에 따르면 벡터화(vectorized) 입력을 지원합니다.
- `CenterRectOnPointd`와 짝을 이루어 서브픽셀 단위의 정밀한 자극 배치에 사용됩니다.

## 관련 함수

- `RectCenter`, `CenterRectOnPoint`, `CenterRectOnPointd`
