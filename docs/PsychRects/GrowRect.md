# GrowRect

- **원문 URL**: https://psychtoolbox.org/docs/GrowRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 픽셀 단위 확장·축소 방식, 다중 사각형 입력 및 유효성 미검사 주의사항)

## 개요

`GrowRect`는 사각형의 네 변을 지정한 픽셀 수만큼 바깥쪽으로 넓혀 사각형을 키우는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/GrowRect.m`)

```matlab
r = GrowRect(r, horizontalPixels, verticalPixels)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `r` | 입력 / 반환 | 크기를 조정할 사각형. 여러 사각형을 `M×4` 행렬로 묶어 한 번에 전달할 수 있습니다. |
| `horizontalPixels` | 입력 | 좌우로 넓힐 픽셀 수(`left`에서 빼고 `right`에 더함) |
| `verticalPixels` | 입력 | 상하로 넓힐 픽셀 수(`top`에서 빼고 `bottom`에 더함) |

## 동작 및 주의사항

- `left`와 `top` 좌표에서 각각 `horizontalPixels`, `verticalPixels`를 빼고, `right`와 `bottom` 좌표에 각각 더해 사각형을 확장합니다(즉 전체 너비는 `2 * horizontalPixels`, 전체 높이는 `2 * verticalPixels`만큼 증가).
- 음수 값을 넣으면 사각형이 축소됩니다. 단, **결과 사각형이 유효한지(`left < right`, `top < bottom`) 검사하지 않으므로** 과도하게 축소하지 않도록 주의해야 합니다.
- **[역주]** 원문 본문에 `"Mx4 matrix Using"`(마침표 누락) 및 `"a negate number os pixels"`(`"a negative number of pixels"`의 오타) 표기가 포함되어 있습니다. 부호가 반대인 축소 중심 함수로는 `InsetRect`가 있습니다.

## 관련 함수

- `InsetRect`, `ScaleRect`, `IsEmptyRect`
