# RectCenter

- **원문 URL**: https://psychtoolbox.org/docs/RectCenter
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정수 중심 좌표 반환 및 벡터화 지원)

## 개요

`RectCenter`는 사각형(`rect`)의 중심에 가장 가까운 정수 좌표 `[x, y]`를 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectCenter.m`)

```matlab
[x, y] = RectCenter(rect);
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 중심을 구할 사각형(또는 사각형 행렬) |
| `x`, `y` | 반환 | 사각형 중심에 가장 가까운 정수 가로·세로 좌표 |

## 동작 및 참고

- `PsychRects` 색인에 따르면 벡터화(vectorized) 입력을 지원합니다.
- 온스크린 창을 연 뒤 `[xCenter, yCenter] = RectCenter(windowRect);` 형태로 화면 정중앙 좌표를 구하는 패턴이 PTB-3 실험 스크립트에서 매우 널리 쓰입니다.
- 정수 반올림 없이 정확한 부동소수점 중심 좌표가 필요하면 `RectCenterd`를 사용합니다.

## 관련 함수

- `RectCenterd`, `CenterRectOnPoint`, `CenterRectOnPointd`, `RectSize`
