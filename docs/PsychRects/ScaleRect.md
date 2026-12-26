# ScaleRect

- **원문 URL**: https://psychtoolbox.org/docs/ScaleRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 가로·세로 배율 곱셈 방식 및 다중 사각형 입력)

## 개요

`ScaleRect`는 사각형의 좌우 좌표에 가로 배율(`horizontalFactor`)을 곱하고 상하 좌표에 세로 배율(`verticalFactor`)을 곱해 사각형 크기를 배율 조정하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/ScaleRect.m`)

```matlab
r = ScaleRect(r, horizontalFactor, verticalFactor)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `r` | 입력 / 반환 | 배율을 적용할 사각형. 여러 사각형을 `M×4` 행렬로 묶어 한 번에 전달할 수 있습니다. |
| `horizontalFactor` | 입력 | `left`와 `right` 좌표에 곱할 가로 배율 |
| `verticalFactor` | 입력 | `top`과 `bottom` 좌표에 곱할 세로 배율 |

## 동작 및 주의사항

- 각 좌표 값 자체에 배율을 곱하므로, 원점 `(0, 0)`에서 떨어진 사각형에 `ScaleRect`를 적용하면 크기뿐 아니라 위치도 원점 기준으로 함께 확대·축소됩니다.
- **[역주]** 사각형 중심을 유지한 채 크기만 배율 조정하려면, 먼저 `[0, 0, w, h]` 기준 사각형에 `ScaleRect`를 적용한 뒤 `CenterRectOnPointd`로 원하는 중심 좌표에 배치하거나, 고정 픽셀만큼 확장·축소하는 `GrowRect`·`InsetRect`를 사용하세요.

## 관련 함수

- `GrowRect`, `InsetRect`, `CenterRectOnPointd`
