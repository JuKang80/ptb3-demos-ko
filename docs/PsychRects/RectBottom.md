# RectBottom

- **원문 URL**: https://psychtoolbox.org/docs/RectBottom
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 `yBottom` 인덱스 상수 역할)

## 개요

`RectBottom`은 Psychtoolbox 사각형 벡터에서 아래쪽 좌표(`yBottom`)가 저장된 요소의 인덱스를 반환하는 상수 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectBottom.m`)

```matlab
yBottom = rect(RectBottom)
```

## 동작 및 활용

- 사각형 `[left, top, right, bottom]`에서 `rect(4)`처럼 숫자를 직접 쓰는 대신 `rect(RectBottom)`으로 표기해 코드 가독성과 실수 방지를 돕습니다.
- `AdjoinRect`, `AlignRect` 등의 함수에 변 지정 인자로 전달하는 데에도 사용됩니다.

## 관련 함수

- `RectLeft`, `RectTop`, `RectRight`, `AdjoinRect`, `AlignRect`
