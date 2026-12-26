# RectRight

- **원문 URL**: https://psychtoolbox.org/docs/RectRight
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 `xRight` 인덱스 상수 역할)

## 개요

`RectRight`는 Psychtoolbox 사각형 벡터에서 오른쪽 좌표(`xRight`)가 저장된 요소의 인덱스를 반환하는 상수 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectRight.m`)

```matlab
xRight = rect(RectRight)
```

## 동작 및 활용

- 사각형 `[left, top, right, bottom]`에서 오른쪽 경계 좌표를 숫자 인덱스 `3` 대신 `RectRight`로 명시적으로 참조할 때 사용합니다.
- `AdjoinRect`, `AlignRect` 등에 변 지정 상수로도 전달할 수 있습니다.

## 관련 함수

- `RectLeft`, `RectTop`, `RectBottom`, `AdjoinRect`, `AlignRect`
