# Screen('DrawDots') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawDots
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DrawDots') — 여러 점을 한 번에 빠르게 그리기](../../docs/Screen/DrawDots.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[minSmoothPointSize, maxSmoothPointSize, minAliasedPointSize, maxAliasedPointSize] = Screen('DrawDots', windowPtr, xy [,size] [,color] [,center] [,dot_type][, lenient]);
```

점(dot) 배열을 빠르게 그립니다. `"xy"`는 `"center"`(기본값 `[0 0]`)를 기준으로 각 점 중심의 x, y 좌표를 담는 2행 행렬입니다.

`"size"`는 각 점의 픽셀 단위 지름입니다(기본값은 `1`). 모든 점에 공통 크기를 지정하는 대신, 각 점마다 서로 다른 점 크기를 정의하는 벡터를 전달할 수도 있습니다. 그래픽 카드마다 점의 최대 크기 제한이 다르며, `10`이나 `63`이 대표적인 한계값입니다.

`"color"`는 각 점 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b a]` 벡터)입니다(기본값은 검정색). 단일 `"color"` 대신 3행 또는 4행 행렬을 전달하여 대응하는 각 점마다 개별 RGB 또는 RGBA 색상을 지정할 수도 있습니다.

`"dot_type"`은 어떤 종류의 점을 그릴지 결정하는 플래그입니다. `0`(기본값)과 `4`는 정사각형 점을 그리며, `1`, `2`, `3`은 안티앨리어싱(anti-aliasing)이 적용된 둥근 점(원)을 그립니다. `1`은 성능을 우선시하며, `2`는 하드웨어가 지원하는 경우 고품질 안티앨리어싱 사용을 시도합니다. `3`은 내장 셰이더 기반 구현을 사용합니다. `dot_type` `1`과 `2`는 모든 그래픽 카드와 드라이버에서 지원되지 않을 수 있습니다. 일부 시스템에서는 이러한 경우 `Screen()`이 자동으로 PTB 자체 구현인 `dot_type` `3`으로 전환합니다. 둥근 점 타입인 `1`, `2`, `3`을 사용할 때는 `Screen('BlendFunction')` 명령으로 적절한 블렌딩 모드(예: `GL_SRC_ALPHA` + `GL_ONE_MINUS_SRC_ALPHA`)를 함께 설정해야 합니다. `dot_type` `4`는 `dot_type` `0`과 마찬가지로 정사각형 점을 그리지만, 효율적인 셰이더 기반 경로를 사용하므로 서로 다른 크기의 점을 대량으로 그릴 때 더 빠를 수 있습니다.

`"lenient"`를 `1`로 설정하면 점 크기의 유효성 검사를 수행하지 않으므로, 하드웨어가 지원한다고 보고하는 크기보다 더 큰 크기를 요청해 볼 수 있습니다.

선택적 반환 인자 `[minSmoothPointSize, maxSmoothPointSize, minAliasedPointSize, maxAliasedPointSize]`를 사용하면 부드러운 안티앨리어싱 점(`dot_type` `1`, `2`, `3`)과 비안티앨리어싱 정사각형 점(`dot_type` `0`, `4`)에 대해 허용되는 최소 및 최대 `'size'`를 조회할 수 있습니다. `[...] = Screen('DrawDots', windowPtr)`와 같이 호출하면 점을 그리지 않고 이러한 점 크기 한계만 조회합니다.

### 관련 항목 (See also)

[BlendFunction](BlendFunction.md)
