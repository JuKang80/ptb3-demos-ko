# AdjoinRect

- **원문 URL**: https://psychtoolbox.org/docs/AdjoinRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 매개변수, 동작 및 관련 항목)

## 개요

`AdjoinRect`는 한 사각형(`rect`)을 기준 사각형(`fixedRect`)의 지정한 변 바깥쪽에 맞닿도록 평행 이동하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/AdjoinRect.m`)

```matlab
rect = AdjoinRect(rect, fixedRect, fixedSide)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 / 반환 | 이동할 대상 사각형(`[left, top, right, bottom]`). 반환값은 `fixedRect`의 지정 변 바깥쪽에 맞닿게 이동된 새 사각형입니다. |
| `fixedRect` | 입력 | 위치 기준이 되는 고정 사각형 |
| `fixedSide` | 입력 | `rect`를 붙일 `fixedRect`의 변. 허용 상수는 `RectLeft`, `RectRight`, `RectTop`, `RectBottom`입니다. |

## 동작 및 참고

- `fixedSide`로 지정한 `fixedRect`의 바깥쪽 변에 `rect`가 나란히 붙도록 이동합니다.
- 자극 옆에 라벨·비교 자극·여백 영역을 정확히 이어 붙일 때 유용합니다.
- **[역주]** `RectLeft`, `RectRight`, `RectTop`, `RectBottom`은 각각 사각형 벡터 `[left, top, right, bottom]`의 인덱스(1, 3, 2, 4)를 반환하는 `PsychRects` 상수 함수입니다.

## 관련 함수

- `AlignRect`, `OffsetRect`, `RectLeft`, `RectRight`, `RectTop`, `RectBottom`
