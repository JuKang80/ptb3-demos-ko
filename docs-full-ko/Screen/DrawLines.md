# Screen('DrawLines') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawLines
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [Screen('DrawLines')](../../docs/Screen/DrawLines.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[minSmoothLineWidth, maxSmoothLineWidth, minAliasedLineWidth, maxAliasedLineWidth] = Screen('DrawLines', windowPtr, xy [,width] [,colors] [,center] [,smooth][,lenient]);
```

지정한 창 `"windowPtr"`에 선 배열을 빠르게 그립니다.

`"xy"`는 선분들의 `x`와 `y` 좌표를 담은 2행 벡터(two-row vector)로, 연속된 열 쌍이 각 선분의 시작점과 끝점의 `(x,y)` 위치를 정의합니다.

> [역주] 원문에서는 `"two-row vector"`(2행 벡터)로 표기했으나, 실제 MATLAB 자료 구조는 선분 개수 `N`에 대해 `2행 × 2N열` 행렬(matrix)입니다.

모든 위치는 `"center"` 기준의 상대 좌표입니다(기본 `center`는 `[0 0]`입니다).

`"width"`는 모든 선에 적용할 전역 두께(픽셀 단위, 기본값 `1`)를 나타내는 스칼라이거나, 각 개별 선마다 별도의 두께 값을 지정하는 벡터입니다.

`"colors"`는 모든 선에 적용할 단일 전역 색상 인자이거나, 각 선에 대한 RGB 또는 RGBA 색상 값들의 배열로, 각 열이 `xy` 위치 인자에서 대응하는 선의 시작점 또는 끝점의 색상에 해당합니다.

> [역주] 원문 앞부분에 `"for each line"`(각 선에 대한)이라고 적혀 있으나 바로 뒤 설명처럼 실제 열 대응 단위는 선분 1개가 아니라 `xy`의 각 시작점·끝점(꼭짓점)마다 1열씩입니다.

선분의 시작점과 끝점에 서로 다른 색상을 지정하면 PTB가 선형 보간(linear interpolation)을 통해 선을 따라 색상이 부드럽게 전환되도록 생성합니다. `colors`를 생략하면 기본 색상은 흰색(white)입니다.

`"smooth"`는 선을 부드럽게(스무딩) 처리할지 결정하는 플래그입니다: `0`(기본값) 스무딩 없음, `1` 스무딩(안티앨리어싱 포함), `2 =` 고품질 스무딩(high quality smoothing).

> [역주] 원문에 `"0 (default) no smoothing, 1 smoothing (with anti-aliasing), 2 = high quality smoothing"`으로 `2`에만 `=` 기호가 붙어 표기가 다소 비일관적입니다.

스무딩을 사용하는 경우 `Screen('BlendFunction')`으로 적절한 블렌딩 모드도 함께 설정해야 합니다.

`"lenient"`를 `1`로 설정하면 선 두께의 유효성을 검사하지 않으므로, 하드웨어가 지원한다고 보고하는 것보다 더 큰 두께를 요청해 볼 수 있습니다.

선택적 반환 인자 `[minSmoothLineWidth, maxSmoothLineWidth, minAliasedLineWidth, maxAliasedLineWidth]`를 통해 스무딩된 안티앨리어싱 선과 비안티앨리어싱 선에 대해 허용되는 최소 및 최대 `'width'`를 조회할 수 있습니다. `[...] = Screen('DrawLines', windowPtr)`처럼 호출하면 선을 그리지 않고 이러한 두께 한계값만 조회합니다.

### 관련 항목 (See also)

`BlendFunction`
