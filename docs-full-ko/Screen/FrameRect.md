# Screen('FrameRect') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FrameRect
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FrameRect') — 사각형 테두리 그리기](../../docs/Screen/FrameRect.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FrameRect', windowPtr [,color] [,rect] [,penWidth]);
```

사각형 `"rect"`의 외곽선을 그립니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라, `[r g b]` 3원소 벡터 또는 `[r g b a]` 4원소 벡터)이며, 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT에서 흰색을 생성합니다. `"rect"`의 기본값은 전체 창입니다.

사각형 하나만 테두리를 그리는 대신 테두리를 그릴 사각형 여러 개의 목록을 한꺼번에 지정할 수도 있습니다. 프레임당 많은 사각형을 그려야 할 때 이 방식이 훨씬 빠릅니다. `n`개의 사각형 테두리를 그리려면 `"rect"`를 `4행 × n열` 행렬로 제공하며, 각 열이 사각형 하나를 지정합니다. 예를 들어 `rect(1,5)`는 5번째 사각형의 왼쪽 경계, `rect(2,5)`는 5번째 사각형의 위쪽 경계, `rect(3,5)`는 5번째 사각형의 오른쪽 경계, `rect(4,5)`는 5번째 사각형의 아래쪽 경계입니다. 각 사각형에 서로 다른 색상을 적용하려면 `"color"`를 `3행 × n열` 또는 `4행 × n열` 행렬로 제공하며, `i`번째 열이 `i`번째 사각형의 색상을 지정합니다.

사각형 테두리를 그리는 데 사용되는 선의 두께를 제어하기 위해 단일 펜 크기 또는 펜 크기 벡터(각 사각형당 하나)를 지정할 수도 있습니다. `"penWidth"`의 기본값은 `1` 픽셀 단위입니다.

### 관련 항목 (See also)

[FillRect](FillRect.md)
