# Screen('FrameRect')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FrameRect
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FrameRect')` 문서 전체 요약·재구성 (단일/다중 사각형 테두리 그리기, `color`·`rect` 행렬 규격, `penWidth` 기본값 `1` 및 사각형별 벡터 지정). 단, `penWidth > 1`일 때 테두리 확장 기준 방향, 1행 그레이스케일 다중 색상 행렬 지원 여부, 하드웨어 선 두께 제한은 원문 미기재(`미확인`).

## 개요

`Screen('FrameRect')`는 지정한 사각형 영역 `rect`의 외곽선(outline)을 그립니다.

```matlab
Screen('FrameRect', windowPtr [,color] [,rect] [,penWidth]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 사각형 테두리를 그릴 대상 창 핸들 |
| `color` | 흰색 (`white`, 해당 창 `pixelSize`의 표준 CLUT 기준) | 픽셀에 채울 CLUT 인덱스(스칼라, `[r g b]` 3원소, 또는 `[r g b a]` 4원소). 다중 사각형에 개별 색상을 지정할 때는 `3행 × n열` 또는 `4행 × n열` 행렬 |
| `rect` | 창 전체 (`entire window`) | 테두리를 그릴 사각형 좌표. 다중 사각형은 `4행 × n열` 행렬 |
| `penWidth` | `1` (픽셀 단위) | 테두리 선 두께. 단일 스칼라 또는 사각형마다 개별 두께를 지정하는 벡터 |

## 다중 사각형 일괄 그리기

- 한 프레임에 여러 사각형 테두리를 그려야 할 때는 `n`개의 사각형을 한꺼번에 전달하는 것이 훨씬 빠릅니다.
- **`rect` 형식 (`4행 × n열` 행렬)**: 각 열이 사각형 하나를 정의합니다.
  - 원문 그대로: `rect(1,5)` = 5번째 사각형 왼쪽 경계(`left border of 5th rectange`), `rect(2,5)` = 위쪽 경계(`top`), `rect(3,5)` = 오른쪽 경계(`right`), `rect(4,5)` = 아래쪽 경계(`bottom`).
  - **[역주]** 원문에 `"5th rectange"`(`rectangle`의 오타)가 있습니다.
- **`color` 형식 (`3행 × n열` 또는 `4행 × n열` 행렬)**: 원문 그대로 `i`번째 열이 `i`번째 사각형의 색상을 지정합니다(`"the i'th column specifiying the color of the i'th rectangle"`).
  - **[역주]** 원문에 `"specifiying"`(`specifying`의 오타)이 있습니다.
- **`penWidth` 지정**: 원문 그대로 단일 펜 크기 또는 사각형당 하나씩 지정하는 펜 크기 벡터(`"a single pen size or a vector pen sizes (one for each rectangle)"`)로 테두리 선 두께를 조절할 수 있으며, 기본값은 **`1` 픽셀 단위**입니다.
  - **[역주]** 원문에 `"a vector pen sizes"`로 전치사 `"of"`가 누락되어 있습니다(정확한 표기는 `"a vector of pen sizes"`).

## 원문 미확인 사항

- `penWidth`가 `1` 픽셀보다 클 때 선 두께가 `rect` 경계의 안쪽·바깥쪽·중앙 중 어느 기준으로 그려지는지: `미확인`
- 다중 사각형 호출 시 1행 그레이스케일 색상 행렬(`1행 × n열`) 전달 가능 여부: `미확인`
- 하드웨어별 `penWidth` 허용 최소·최대 두께 제한 여부: `미확인`

## 관련 함수

- `FillRect`
