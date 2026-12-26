# Screen('FillRect') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FillRect
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [Screen('FillRect')](../../docs/Screen/FillRect.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FillRect', windowPtr [,color] [,rect] )
```

`"rect"` 영역을 채웁니다. `"color"`는 각 픽셀에 써 넣을 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터 또는 `[r g b a]` 4원소 벡터)이며, 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT 기준 흰색(white)입니다. 기본 `"rect"`는 창 전체이므로, 이 함수를 사용해 창을 지울 수 있습니다. 창 전체를 지우면 해당 창의 배경색이 그 지우기 색상(clear color)으로 설정된다는 점에 유의하십시오. 즉, 이후 호출되는 `Screen('Flip')` 명령들도 `Screen('FillRect')`에서 지정한 새 배경 지우기 색상으로 화면을 지우게 됩니다.

사각형 하나를 채우는 대신 채울 여러 사각형의 목록을 지정할 수도 있으며, 한 프레임에 많은 사각형을 그려야 할 때 이 방식이 훨씬 빠릅니다. `n`개의 사각형을 채우려면 `"rect"`를 4행 × `n`열 행렬로 제공하여 각 열이 사각형 하나를 지정하도록 합니다. 예를 들어 `rect(1,5)`=5번째 사각형의 왼쪽 경계, `rect(2,5)`=5번째 사각형의 위쪽 경계, `rect(3,5)`=5번째 사각형의 오른쪽 경계, `rect(4,5)`=5번째 사각형의 아래쪽 경계입니다.

> [역주] 원문에 `"rect(1,5)=left border of 5th rectange"`로 `"rectange"`(`rectangle`의 오타)가 있습니다.

사각형들이 서로 다른 색상을 가져야 한다면 `"color"`를 3행 또는 4행 × `n`열 행렬로 제공하여 `i`번째 열이 `i`번째 사각형의 색상을 지정하도록 합니다.

> [역주] 원문에 `"the i'th column specifiying the color of the i'th rectangle."`로 `"specifiying"`(`specifying`의 오타)가 있습니다.

### 관련 항목 (See also)

`FrameRect`
