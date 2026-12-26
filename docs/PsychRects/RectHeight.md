# RectHeight

- **원문 URL**: https://psychtoolbox.org/docs/RectHeight
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 높이 반환 동작)

## 개요

`RectHeight`는 사각형(`rect`)의 세로 높이(`height`)를 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectHeight.m`)

```matlab
height = RectHeight(rect)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 높이를 구할 사각형(`[left, top, right, bottom]`) |
| `height` | 반환 | 사각형의 높이(`bottom - top`) |

## 활용 참고

- 너비와 높이를 한 번에 얻고 싶다면 `RectSize`를, MATLAB 이미지 행렬 크기에 해당하는 `[rows, columns]` 형태가 필요하면 `SizeOfRect`를 사용합니다.

## 관련 함수

- `RectWidth`, `RectSize`, `SizeOfRect`, `RectTop`, `RectBottom`
