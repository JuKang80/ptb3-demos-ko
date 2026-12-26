# RectSize

- **원문 URL**: https://psychtoolbox.org/docs/RectSize
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 너비·높이 반환 동작)

## 개요

`RectSize`는 사각형(`rect`)의 가로 너비(`width`)와 세로 높이(`height`)를 함께 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectSize.m`)

```matlab
[width, height] = RectSize(rect)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 크기를 구할 사각형(`[left, top, right, bottom]`) |
| `width` | 반환 | 사각형의 가로 너비 |
| `height` | 반환 | 사각형의 세로 높이 |

## 활용 참고

- 반환 순서가 `[width, height]`(가로 먼저, 세로 나중)이므로, MATLAB 이미지 행렬의 `[rows, columns]`(세로 먼저, 가로 나중) 순서를 반환하는 `SizeOfRect`와 혼동하지 않도록 주의하세요.

## 관련 함수

- `SizeOfRect`, `RectWidth`, `RectHeight`, `RectCenter`
