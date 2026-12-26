# RectWidth

- **원문 URL**: https://psychtoolbox.org/docs/RectWidth
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 너비 반환 동작)

## 개요

`RectWidth`는 사각형(`rect`)의 가로 너비(`width`)를 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectWidth.m`)

```matlab
width = RectWidth(rect)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 너비를 구할 사각형(`[left, top, right, bottom]`) |
| `width` | 반환 | 사각형의 너비(`right - left`) |

## 활용 참고

- 너비와 높이를 동시에 얻으려면 `RectSize`를, MATLAB 배열 크기 `[rows, columns]`가 필요하면 `SizeOfRect`를 사용합니다.

## 관련 함수

- `RectHeight`, `RectSize`, `SizeOfRect`, `RectLeft`, `RectRight`
