# RectOfMatrix

- **원문 URL**: https://psychtoolbox.org/docs/RectOfMatrix
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 이미지 행렬의 경계 사각형 반환)

## 개요

`RectOfMatrix`는 이미지로 표현된 MATLAB 행렬(`mat`)을 입력받아 그 경계를 나타내는 Psychtoolbox 사각형(`rect`)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/RectOfMatrix.m`)

```matlab
rect = RectOfMatrix(mat)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `mat` | 입력 | 크기를 측정할 이미지 행렬 |
| `rect` | 반환 | 해당 이미지의 경계를 나타내는 Psychtoolbox 사각형(`[0, 0, columns, rows]` 형태) |

## 활용 참고

- `imread` 등으로 불러온 이미지 행렬의 크기에 맞는 원본 사각형을 바로 생성할 때 유용하며, 역방향 변환(사각형에서 MATLAB 배열 크기 `[rows, columns]` 추출)은 `SizeOfRect`가 담당합니다.
- **[역주]** MATLAB 행렬은 `(행, 열) = (높이, 너비)` 순서이지만 Psychtoolbox 사각형은 `[left, top, right, bottom]` 순서이므로, 행·열을 직접 뒤바꾸는 실수를 줄이기 위해 `RectOfMatrix` 사용이 권장됩니다.

## 관련 함수

- `SetRect`, `SizeOfRect`, `RectSize`
