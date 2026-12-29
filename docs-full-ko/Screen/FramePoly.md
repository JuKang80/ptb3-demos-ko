# Screen('FramePoly') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FramePoly
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FramePoly') — 꼭짓점 목록으로 다각형 테두리 그리기](../../docs/Screen/FramePoly.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FramePoly', windowPtr [,color], pointList [,penWidth]);
```

다각형의 테두리(frame)를 그립니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b a]` 벡터)이며, 기본값은 흰색을 생성합니다. `"pointList"`는 행렬로, 각 행이 꼭짓점의 `(x, y)` 좌표를 지정합니다.

### 관련 항목 (See also)

[FillPoly](FillPoly.md)
