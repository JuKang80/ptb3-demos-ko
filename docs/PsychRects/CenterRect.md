# CenterRect

- **원문 URL**: https://psychtoolbox.org/docs/CenterRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정수 오프셋 이동 동작 및 반환값)

## 개요

`CenterRect`는 첫 번째 사각형(`rect`)을 두 번째 기준 사각형(`fixedRect`)의 정중앙에 오도록 정수 오프셋(integer offset)만큼 이동하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/CenterRect.m`)

```matlab
[rect, dh, dv] = CenterRect(rect, fixedRect)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 / 반환 | 중앙에 배치할 사각형. 반환값은 `fixedRect` 중앙으로 이동된 사각형입니다. |
| `fixedRect` | 입력 | 기준 영역 사각형(예: 온스크린 창의 `windowRect`) |
| `dh` | 반환 | 적용된 가로(horizontal) 정수 이동량 |
| `dv` | 반환 | 적용된 세로(vertical) 정수 이동량 |

## 활용 참고

- 특정 사각형(예: `screenRect`)의 중앙에 자극 사각형을 배치하고, 그때 실제로 이동한 픽셀 양(`dh`, `dv`)까지 함께 받아야 할 때 사용합니다.
- 사각형이 아닌 임의의 `(x, y)` 좌표 중심으로 이동하려면 `CenterRectOnPoint` 또는 `CenterRectOnPointd`를 사용합니다.

## 관련 함수

- `CenterRectOnPoint`, `CenterRectOnPointd`, `CenterRectArrayOnPoint`, `AlignRect`, `OffsetRect`
