# RectLeft

- **원문 URL**: https://psychtoolbox.org/docs/RectLeft
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 `xLeft` 인덱스 상수 역할)

## 개요

`RectLeft`는 Psychtoolbox 사각형 벡터에서 왼쪽 좌표(`xLeft`)가 저장된 요소의 인덱스를 반환하는 상수 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectLeft.m`)

```matlab
xLeft = rect(RectLeft)
```

## 동작 및 활용

- 사각형 `[left, top, right, bottom]`의 첫 번째 요소를 숫자 `1` 대신 의미가 드러나는 이름 `RectLeft`로 참조할 때 사용합니다.
- `AdjoinRect`, `AlignRect` 등에 변 지정 상수로도 전달할 수 있습니다.

## 관련 함수

- `RectTop`, `RectRight`, `RectBottom`, `AdjoinRect`, `AlignRect`
