# Screen('FillOval')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FillOval
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FillOval')` 문서 전체 요약·재구성 (단일/다중 타원 채우기, `color`·`rect` 행렬 규격, `perfectUpToMaxDiameter` 성능 힌트). 단, 단일 타원 호출 시 RGBA 4원소 색상 지원 여부, 다중 타원 1행 그레이스케일 행렬 지원 여부, 지름 초과 시 근사 방식은 원문 미기재(`미확인`).

## 개요

`Screen('FillOval')`은 지정한 사각형 영역 `rect`에 내접하는 타원(ellipse) 내부를 `color`로 채워 그립니다.

```matlab
Screen('FillOval', windowPtr [,color] [,rect] [,perfectUpToMaxDiameter]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 타원을 그릴 대상 창 핸들 |
| `color` | 흰색 (`white`, 해당 창 `pixelSize`의 표준 CLUT 기준) | 픽셀에 채울 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터). 다중 타원에 개별 색상을 지정할 때는 `3행 × n열` 또는 `4행 × n열` 행렬 |
| `rect` | 창 전체 (`whole window`) | 타원이 내접할 경계 사각형. 다중 타원은 `4행 × n열` 행렬 |
| `perfectUpToMaxDiameter` | 전체 디스플레이 크기 (`full display size`) | 타원이 완벽한 형태로 그려지도록 보장할 최대 지름(픽셀 단위) 힌트 |

- 원문 그대로: `"inscribed within "rect"."color" is the clut index (scalar or [r g b] triplet)"`로 설명하며, 단일 타원 설명에는 `[r g b]` 3원소만 적혀 있는 반면 아래 다중 타원 설명에서는 3행 또는 4행(`RGBA`) 행렬을 안내합니다.
  - **[역주]** (1) 원문에서 `"rect".`과 `"color"` 사이에 공백이 누락되어 있습니다. (2) 단일 타원 설명에는 `[r g b a]` 4원소 표기가 빠져 있어 다중 타원의 `3 or 4 row` 설명과 다소 비대칭적입니다.

## 다중 타원 일괄 그리기

- 한 프레임에 여러 타원을 그려야 할 때는 한 번에 `n`개의 타원 목록을 전달하는 방식이 훨씬 빠릅니다.
- **`rect` 형식 (`4행 × n열` 행렬)**: 각 열이 타원 하나를 정의합니다.
  - 예: `rect(1,5)` = 5번째 타원의 왼쪽 경계(`left`), `rect(2,5)` = 위쪽 경계(`top`), `rect(3,5)` = 오른쪽 경계(`right`), `rect(4,5)` = 아래쪽 경계(`bottom`)
- **`color` 형식 (`3행 × n열` 또는 `4행 × n열` 행렬)**: 원문 그대로 `i`번째 열이 `i`번째 타원의 색상을 지정합니다(`"the i'th column specifiying the color of the i'th oval"`).
  - **[역주]** 원문에 `"specifiying"`(`specifying`의 오타)이 있습니다.

## `perfectUpToMaxDiameter` 성능 힌트

- 타원이 깨짐 없이 완벽하게 그려져야 하는 최대 지름(픽셀 단위)을 지정합니다.
- 기본값은 **전체 디스플레이 크기**이므로 기본적으로 모든 타원이 완벽하게 그려지지만, 그만큼 속도 저하(speed penalty)가 발생할 수 있습니다.
- 그려질 타원의 지름이 특정 크기를 넘지 않는다는 것을 미리 알고 있다면 그 값을 `perfectUpToMaxDiameter`로 넘겨 그리기 속도를 높일 여지를 줄 수 있습니다.

## 원문 미확인 사항

- 단일 타원 호출 시 `[r g b a]` 4원소 색상 벡터 지원 여부: `미확인`
- 다중 타원 호출 시 1행 그레이스케일 색상 행렬(`1행 × n열`) 전달 가능 여부: `미확인`
- `perfectUpToMaxDiameter`를 초과하는 크기의 타원이 내부적으로 어떻게 근사 렌더링되는지: `미확인`

## 관련 함수

- `FrameOval`
