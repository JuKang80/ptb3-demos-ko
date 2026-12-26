# Screen('DrawLines')

> 📘 원문 번역본: [Screen('DrawLines') — 원문 충실 번역](../../docs-full-ko/Screen/DrawLines.md)

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawLines
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('DrawLines')` 문서 전체 요약·재구성 (선분 좌표 쌍 형식, 선 두께·색상 및 선형 보간 그라데이션, `smooth` 0~2 모드, `lenient` 플래그, 하드웨어 선 두께 한계 조회). 단, `lenient` 생략 시 기본값과 `smooth` 사용 시 권장 블렌딩 상수명은 원문 미기재(`미확인`).

## 개요

`Screen('DrawLines')`는 지정한 창 `windowPtr`에 여러 개의 선분(line segment)을 빠르게 그립니다. `xy`를 생략하고 `windowPtr`만 전달하면 선을 그리지 않고 하드웨어가 지원하는 선 두께 한계만 조회할 수 있습니다.

```matlab
[minSmoothLineWidth, maxSmoothLineWidth, minAliasedLineWidth, maxAliasedLineWidth] = Screen('DrawLines', windowPtr, xy [,width] [,colors] [,center] [,smooth][,lenient]);
```

## 주요 인자

- **`xy`**: 원문 그대로 선분의 x, y 좌표를 담은 2행 벡터(`two-row vector`)이며, **연속된 열 쌍(pairs of consecutive columns)**이 각 선분의 시작점 `(x, y)`와 끝점 `(x, y)`를 정의합니다. 모든 좌표는 `center` 기준의 상대 좌표입니다.
  - **[역주]** 실제 MATLAB 자료 구조는 선분 개수 `N`에 대해 `2행 × 2N열` **행렬(matrix)**이지만, 원문에서는 `"two-row vector"`로 표기했습니다.
- **`center`**: 좌표 기준점(원점 오프셋). 기본값은 **`[0 0]`**입니다.
- **`width`**: 선 두께(픽셀 단위). 모든 선에 적용할 단일 스칼라(기본값 **`1`**) 또는 선분마다 개별 두께를 지정하는 벡터를 전달합니다.
- **`colors`**:
  - 생략 시 기본값은 **흰색(white)**입니다.
  - 모든 선에 적용할 단일 색상을 지정하거나, RGB(3행) 또는 RGBA(4행) 색상 배열을 전달합니다.
  - 원문 그대로: 배열 전달 시 `"an array of rgb or rgba color values for each line, where each column corresponds to the color of the corresponding line start or endpoint in the xy position argument"`로 설명하며, 선분의 시작점과 끝점에 서로 다른 색을 지정하면 PTB가 **선형 보간(linear interpolation)**으로 선을 따라 색이 부드럽게 변하도록 그립니다.
  - **[역주]** 원문 앞부분에 `"for each line"`이라 적혀 있으나 바로 뒤 설명처럼 실제 열 대응 단위는 선분 1개가 아니라 `xy`의 **각 시작점·끝점(꼭짓점)**마다 1열씩(총 `2N`열)입니다.
- **`lenient`**: `1`로 설정하면 선 두께 유효성 검사를 건너뛰어, 하드웨어가 지원한다고 보고한 상한보다 더 굵은 선을 시도해 볼 수 있습니다.

## 스무딩 및 안티앨리어싱 (`smooth`)

| `smooth` | 동작 |
|---|---|
| `0` (**기본값**) | 스무딩 없음 |
| `1` | 스무딩 적용 (안티앨리어싱 포함) |
| `2` | 고품질 스무딩 (`high quality smoothing`) |

- **[역주]** 원문에 `"0 (default) no smoothing, 1 smoothing (with anti-aliasing), 2 = high quality smoothing"`처럼 `2`에만 `=` 기호가 붙어 표기가 다소 비일관적입니다.
- **알파 블렌딩 필수**: 스무딩(`smooth` `1` 또는 `2`)을 사용할 때는 반드시 `Screen('BlendFunction')`으로 적절한 블렌딩 모드를 함께 설정해야 합니다.

## 하드웨어 선 두께 한계 조회

- 선택적 반환값 `[minSmoothLineWidth, maxSmoothLineWidth, minAliasedLineWidth, maxAliasedLineWidth]`를 통해 스무딩(안티앨리어싱) 선과 비안티앨리어싱 선에 허용되는 최소·최대 `width`를 조회할 수 있습니다.
- `[...] = Screen('DrawLines', windowPtr)`처럼 `windowPtr`만 전달하면 선을 그리지 않고 이 한계값들만 반환합니다.

## 원문 미확인 사항

- `lenient` 인자 생략 시 기본값(문맥상 `0`이나 원문 미명시): `미확인`
- `smooth` 활성화 시 권장되는 구체적 `Screen('BlendFunction')` 상수 조합(본 원문에는 상수명 미기재): `미확인`
- `xy`의 열 개수가 홀수일 때의 처리 및 `colors`에 1행 그레이스케일 배열 전달 가능 여부: `미확인`

## 관련 함수

- `BlendFunction`
