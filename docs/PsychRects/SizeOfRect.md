# SizeOfRect

- **원문 URL**: https://psychtoolbox.org/docs/SizeOfRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 사각형에서 MATLAB 이미지 배열 크기 `[rows, columns]` 반환)

## 개요

`SizeOfRect`는 Psychtoolbox 사각형(`[left, top, right, bottom]`)을 입력받아 해당 영역의 모든 픽셀을 담을 수 있는 최소 MATLAB 배열(이미지) 크기 `[rows, columns]`를 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/SizeOfRect.m`)

```matlab
s = SizeOfRect(rect);
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 | 대상 사각형(`[left, top, right, bottom]`) |
| `s` | 반환 | 해당 사각형의 모든 픽셀을 담는 MATLAB 배열의 크기 `[rows, columns]`(즉 `[높이, 너비]`) |

## 주의사항

- `RectSize`는 `[width, height]`(가로, 세로) 순서로 두 출력 인자를 반환하지만, `SizeOfRect`는 MATLAB `size()` 규칙에 맞춰 `[rows, columns]`(세로, 가로) 순서의 벡터를 반환합니다. `zeros(SizeOfRect(rect))`처럼 이미지 행렬을 미리 할당할 때 편리합니다.

## 관련 함수

- `RectOfMatrix`, `RectHeight`, `RectWidth`, `RectSize`
