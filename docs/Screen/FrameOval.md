# Screen('FrameOval')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FrameOval
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FrameOval')` 문서 전체 요약·재구성 (단일/다중 타원 외곽선 그리기, `color`·`rect` 행렬 규격, `penWidth`·`penHeight`·`penMode` 동작 및 비원형 타원 선 두께 제약). 단, 단일 타원 호출 시 RGBA 4원소 색상 지원 여부, 다중 타원 1행 그레이스케일 행렬 지원 여부, `penWidth > 1`일 때 테두리 확장 기준 방향 및 하드웨어 상한은 원문 미기재(`미확인`).

## 개요

`Screen('FrameOval')`은 지정한 사각형 영역 `rect`에 내접하는 타원(oval)의 외곽선(outline)을 그립니다.

```matlab
Screen('FrameOval', windowPtr [, color] [, rect] [, penWidth] [, penHeight] [, penMode]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 타원 외곽선을 그릴 대상 창 핸들 |
| `color` | 흰색 (`white`, 해당 창 `pixelSize`의 표준 CLUT 기준) | 픽셀에 채울 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터). 다중 타원에 개별 색상을 지정할 때는 `3행 × n열` 또는 `4행 × n열` 행렬 |
| `rect` | 창 전체 (`entire window`) | 타원이 내접할 경계 사각형. 다중 타원은 `4행 × n열` 행렬 |
| `penWidth` | `1` (기본 펜 크기 `(1,1)`) | 테두리 가로 선 두께. 다중 타원에서는 공통 스칼라 또는 타원별 개별 두께 지정 가능 |
| `penHeight` | `1` (기본 펜 크기 `(1,1)`) | 테두리 세로 선 두께. 단일 타원에서 `penWidth`와 같아야 하며 다중 타원에서는 무시됨 |
| `penMode` | (무시됨) | 원문에 따라 완전히 무시되는 인자 |

- 원문 그대로: 단일 타원 설명에는 `color`를 `"(scalar or [r g b] triplet)"`으로만 적고 있으나, 아래 다중 타원 설명에서는 `3행` 또는 `4행` 행렬(`RGBA`)을 안내합니다.
  - **[역주]** 단일 타원 설명에는 `[r g b a]` 4원소 표기가 빠져 있어 다중 타원의 `3 or 4 row` 설명과 비대칭적입니다.

## 펜 크기 및 제약 사항

- 기본 펜 크기는 **`(1,1)`**이며, `penMode` 인자는 무시됩니다.
- `penWidth`는 `penHeight`와 같아야 합니다. 서로 다른 값을 전달하면 `FrameOval`은 두 값 중 **최댓값(maximum value)**을 선택합니다.
- **알려진 제한 사항**: 원이 아닌 타원(non-circular ovals)에서는 테두리 선 두께가 균일하지 않게(non-uniform) 그려집니다.

## 다중 타원 일괄 그리기

- 한 프레임에 여러 타원 외곽선을 그려야 할 때는 `n`개의 타원 목록을 한 번에 전달하는 방식이 더 빠릅니다.
- **`rect` 형식 (`4행 × n열` 행렬)**: 각 열이 타원 하나를 정의합니다.
  - 예: `rect(1,5)` = 5번째 타원의 왼쪽 경계(`left`), `rect(2,5)` = 위쪽 경계(`top`), `rect(3,5)` = 오른쪽 경계(`right`), `rect(4,5)` = 아래쪽 경계(`bottom`)
- **`color` 형식 (`3행 × n열` 또는 `4행 × n열` 행렬)**: 원문 그대로 `i`번째 열이 `i`번째 타원의 색상을 지정합니다(`"the i'th column specifiying the color of the i'th oval"`).
  - **[역주]** 원문에 `"specifiying"`(`specifying`의 오타)이 있습니다.
- **다중 타원 시 `penWidth`·`penHeight`·`penMode`**:
  - 여러 타원을 한 번에 그릴 때는 `penHeight`와 `penMode`가 **완전히 무시**됩니다.
  - 원문 그대로: `"The penWidth argument defines the size of each drawn oval."`이라고 설명하며, 모든 타원에 공통 `penWidth` 하나를 지정하거나 타원별 개별 `penWidth`를 전달할 수 있습니다.
  - **[역주]** 원문에 `"the size of each drawn oval"`(각 타원의 크기)이라고 적혀 있으나, 타원 크기는 `rect`가 결정하므로 문맥상 각 타원 테두리의 **선 두께(pen width/size)**를 뜻합니다.

## 원문 미확인 사항

- 단일 타원 호출 시 `[r g b a]` 4원소 색상 벡터 지원 여부: `미확인`
- 다중 타원 호출 시 1행 그레이스케일 색상 행렬(`1행 × n열`) 전달 가능 여부: `미확인`
- `penWidth`가 `1`보다 클 때 테두리가 `rect` 경계의 안쪽·바깥쪽·중앙 중 어느 기준으로 그려지는지 및 하드웨어 허용 최대 선 두께: `미확인`

## 관련 함수

- `FillOval`
