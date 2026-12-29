# Screen('FillPoly') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FillPoly
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FillPoly') — 꼭짓점 목록으로 다각형 내부 채우기](../../docs/Screen/FillPoly.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FillPoly', windowPtr [,color], pointList [, isConvex]);
```

다각형 내부를 채웁니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b]`·`[r g b a]` 벡터)이며, 기본값은 흰색을 생성합니다. `"pointList"`는 행렬로, 각 행이 꼭짓점의 `(x, y)` 좌표를 지정합니다.

선택적 플래그 `'isConvex'`를 사용하면 다각형이 볼록 다각형(convex, 값 `1`)인지 오목 다각형(concave, 값 `0`)인지를 루틴에 미리 알려 줄 수 있습니다. 이를 통해 루틴이 볼록성(convexity) 검사를 건너뛸 수 있으므로, 타이밍에 민감한 스크립트에서 연산 시간을 약간 절약할 수 있습니다.

채워진 다각형을 그리는 작업은 연산량이 많고 비교적 느린 작업입니다. 일반적으로 볼록 다각형은 꽤 빠르게 그려지지만, 오목하면서도 자기 교차하지 않는(not self-intersecting) 다각형은 훨씬 느리며(30배 초과 저하), 오목하면서 자기 교차하는(self-intersecting) 다각형은 극도로 느립니다(예: 2,000배 초과 저하). 꼭짓점이 많고 매우 불규칙한 다각형을 그려야 한다면, `'FillPoly'`에 넘기기 전에 어떤 방식으로든 전처리하여 더 볼록하고 규칙적인 여러 다각형의 시퀀스로 분할하는 것이 좋습니다. 또는 해당 유형의 다각형을 그리는 데 최적화된 사용자 정의 그리기 함수를 직접 작성해 사용하는 방법을 고려할 수도 있습니다.

### 관련 항목 (See also)

[FramePoly](FramePoly.md)
