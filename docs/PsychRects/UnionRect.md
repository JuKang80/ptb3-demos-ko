# UnionRect

- **원문 URL**: https://psychtoolbox.org/docs/UnionRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 두 사각형을 모두 포함하는 최소 외접 사각형 반환)

## 개요

`UnionRect`는 두 사각형 `a`와 `b`를 모두 포함하는 가장 작은 사각형(최소 외접 사각형, bounding rect)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/UnionRect.m`)

```matlab
newRect = UnionRect(a, b)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `a`, `b` | 입력 | 합집합 경계를 구할 두 사각형 |
| `newRect` | 반환 | `a`와 `b`를 모두 포함하는 최소 사각형 |

## 활용 참고

- 여러 자극 요소가 차지하는 전체 화면 영역(bounding box)을 계산하거나, 두 영역을 함께 덮어 지워야 할 최소 영역을 구할 때 유용합니다.
- 두 사각형의 겹치는 교집합 영역을 구하려면 `ClipRect`를 사용합니다.

## 관련 함수

- `ClipRect`, `IsEmptyRect`, `CenterRectArrayOnPoint`
