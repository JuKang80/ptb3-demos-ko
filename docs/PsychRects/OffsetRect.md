# OffsetRect

- **원문 URL**: https://psychtoolbox.org/docs/OffsetRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 단일·다중 이동량 및 다중 사각형 행렬 벡터화 지원)

## 개요

`OffsetRect`는 사각형(`oldRect`)을 지정한 가로 이동량 `x`와 세로 이동량 `y`만큼 평행 이동하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/OffsetRect.m`)

```matlab
newRect = OffsetRect(oldRect, x, y)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `oldRect` | 입력 | 이동할 단일 사각형 또는 여러 사각형이 담긴 행렬 |
| `x` | 입력 | 가로(수평) 이동량(스칼라 또는 `n`개의 이동량을 담은 열 벡터) |
| `y` | 입력 | 세로(수직) 이동량(스칼라 또는 `n`개의 이동량을 담은 열 벡터) |
| `newRect` | 반환 | 이동이 적용된 사각형(또는 사각형 행렬) |

## 벡터화 동작 모드

`OffsetRect`는 단일 사각형 이동 외에도 두 가지 벡터화 사용 방식을 지원합니다.

1. **하나의 사각형을 여러 위치로 복제 이동**: `x`와 `y`에 길이 `n`인 열 벡터(column vector)를 전달하면 `oldRect`의 복사본 `n`개를 각각 대응하는 `(x, y)`만큼 이동해 반환합니다.
2. **여러 사각형을 동일한 이동량으로 동시 이동**: `oldRect`에 사각형 행렬을 넣고 `x`, `y`에 단일 스칼라 값을 전달하면 모든 사각형에 공통 오프셋을 한 번에 적용합니다.

## 관련 함수

- `CenterRect`, `CenterRectOnPoint`, `CenterRectOnPointd`, `CenterRectArrayOnPoint`, `AdjoinRect`
