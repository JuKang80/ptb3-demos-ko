# Screen('DrawDots')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawDots
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('DrawDots')` 문서 전체 요약·재구성 (좌표·크기·색상 인자, `dot_type` 0~4 모드 및 셰이더 경로, `lenient` 플래그, 하드웨어 점 크기 한계 조회). 단, `lenient` 생략 시 기본값과 단일 3원소 `[r g b]` 색상 입력의 명시적 허용 여부는 원문 미기재(`미확인`).

## 개요

`Screen('DrawDots')`는 여러 개의 점(dot) 배열을 빠르게 그립니다. `xy`를 생략하고 `windowPtr`만 전달하면 점을 그리지 않고 그래픽 하드웨어가 지원하는 점 크기 한계만 조회할 수 있습니다.

```matlab
[minSmoothPointSize, maxSmoothPointSize, minAliasedPointSize, maxAliasedPointSize] = Screen('DrawDots', windowPtr, xy [,size] [,color] [,center] [,dot_type][, lenient]);
```

## 주요 인자

- **`xy`**: 원문 그대로 점 중심의 x, y 좌표를 담은 2행 벡터(`two-row vector`)이며, 모든 좌표는 `center` 기준의 상대 좌표입니다.
  - **[역주]** 점이 여러 개일 때 실제 MATLAB 자료 구조는 `2행 × N열` **행렬(matrix)**이지만, 원문에서는 `"two-row vector"`(및 아래 색상의 `"3 or 4 row vector"`)로 표현하고 있습니다.
- **`center`**: 좌표 기준점(원점 오프셋). 기본값은 **`[0 0]`**입니다.
- **`size`**: 각 점의 지름(픽셀 단위). 기본값은 **`1`**입니다.
  - 모든 점에 공통 스칼라를 지정하거나, 점마다 다른 크기를 지정하는 벡터를 전달할 수 있습니다.
  - 최대 점 크기 제한은 그래픽 카드마다 다르며, 원문에서는 **`10`** 또는 **`63`** 픽셀이 전형적인 상한이라고 안내합니다.
- **`color`**: 원문 그대로 각 점 픽셀에 기록할 CLUT 인덱스(`the the clut index`, 스칼라 또는 `[r g b a]` 벡터)이며 기본값은 **검정(black)**입니다.
  - 점마다 개별 RGB 또는 RGBA 색상을 지정하려면 원문 그대로 3행 또는 4행 벡터(`3 or 4 row vector,which specifies ...`)를 전달합니다.
  - **[역주]** 원문에 `"the the"` 중복 오타와 `"vector,which"`(쉼표 뒤 띄어쓰기 누락)가 있습니다.
- **`lenient`**: `1`로 설정하면 점 크기 유효성 검사를 건너뛰어, 하드웨어가 지원한다고 보고한 범위보다 큰 크기를 시도해 볼 수 있습니다.

## 점 모양 및 렌더링 모드 (`dot_type`)

| `dot_type` | 형태 | 안티앨리어싱 | 설명 |
|---|---|---|---|
| `0` (**기본값**) | 사각형 | 없음 | 기본 사각형 점 |
| `1` | 원형 | 있음 | 성능을 우선하는 원형 안티앨리어싱 점 |
| `2` | 원형 | 있음 | 하드웨어가 지원할 경우 고품질 안티앨리어싱 적용 |
| `3` | 원형 | 있음 | 내장 **셰이더** 기반 구현(`builtin shader-based implementation`) 사용 |
| `4` | 사각형 | 없음 | `dot_type` `0`과 같은 사각형 점이나, 효율적인 **셰이더** 기반 경로를 사용해 크기가 서로 다른 점을 대량으로 그릴 때 더 빠를 수 있음 |

- **[역주]** 원문 `"3 Uses a builtin shader-based implementation."`에서 문장 중간의 `Uses`가 대문자로 표기되어 있습니다(`builtin`은 표준 철자 `built-in`).
- **하드웨어 폴백**: `dot_type` `1`과 `2`는 모든 그래픽 카드·드라이버에서 지원되지 않을 수 있으며, 일부 시스템에서는 이 경우 `Screen()`이 자동으로 자체 구현인 **`dot_type` `3`**으로 전환합니다.
- **알파 블렌딩 필수**: 원형 점(`dot_type` `1`, `2`, `3`)을 사용할 때는 `Screen('BlendFunction')`으로 적절한 블렌딩 모드(예: `GL_SRC_ALPHA` + `GL_ONE_MINUS_SRC_ALPHA`)를 반드시 함께 설정해야 합니다.

## 하드웨어 점 크기 한계 조회

- 선택적 반환값 `[minSmoothPointSize, maxSmoothPointSize, minAliasedPointSize, maxAliasedPointSize]`를 통해 부드러운 안티앨리어싱 점(`dot_type` `1`, `2`, `3`)과 비안티앨리어싱 사각형 점(`dot_type` `0`, `4`)에 허용되는 최소·최대 `size`를 조회할 수 있습니다.
- `[...] = Screen('DrawDots', windowPtr)`처럼 `windowPtr`만 넘겨 호출하면 점을 그리지 않고 이 한계값들만 반환합니다.

## 원문 미확인 사항

- `lenient` 인자 생략 시 기본값(문맥상 `0`이나 원문 미명시): `미확인`
- 단일 색상으로 3원소 `[r g b]` 벡터를 넘겼을 때의 동작 및 `Screen('ColorRange')` 설정에 따른 색상 스케일(`0~255` vs `0~1`): `미확인`
- `dot_type` `3`·`4`의 셰이더 경로가 하드웨어 보고 `maxSmoothPointSize`/`maxAliasedPointSize`를 초과하는 점 크기를 실제로 어디까지 지원하는지 여부: `미확인`

## 관련 함수

- `BlendFunction`
