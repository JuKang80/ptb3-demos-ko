# CenterRectArrayOnPoint

- **원문 URL**: https://psychtoolbox.org/docs/CenterRectArrayOnPoint
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 경계 상자 중심 기준 그룹 이동 동작)

## 개요

`CenterRectArrayOnPoint`는 여러 개의 사각형 묶음(`rects`) 전체의 경계 상자(bounding box) 중심이 지정한 좌표 `(x, y)`에 놓이도록 그룹 전체를 한꺼번에 이동하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/CenterRectArrayOnPoint.m`)

```matlab
rects = CenterRectArrayOnPoint(rects, x, y)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rects` | 입력 / 반환 | 사각형 묶음 배열. 반환값은 상대적 배치를 유지한 채 전체가 이동된 사각형 묶음입니다. |
| `x`, `y` | 입력 | 전체 경계 상자의 중심을 맞출 목표 좌표 |

## 동작 특징

- 개별 사각형을 각각 `(x, y)`에 겹쳐 놓는 것이 아니라, `rects` 전체를 감싸는 외접 경계 상자의 중심을 `(x, y)`로 옮기며 모든 사각형을 동일한 이동량만큼 이동합니다.
- 여러 도형으로 구성된 복합 자극이나 자극 배열의 상대적 위치 관계를 유지한 채 화면의 특정 위치로 옮길 때 유용합니다.

## 관련 함수

- `CenterRectOnPoint`, `CenterRectOnPointd`, `CenterRect`, `OffsetRect`
