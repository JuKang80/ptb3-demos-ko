# Screen('FillOval') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FillOval
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FillOval') — 사각형에 내접하는 타원·원 채우기](../../docs/Screen/FillOval.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FillOval', windowPtr [,color] [,rect] [,perfectUpToMaxDiameter]);
```

`"rect"` 안에 내접하는 타원(ellipse)의 내부를 지정한 색상으로 채웁니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터)이며, 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT에서 흰색을 생성합니다. `"rect"`의 기본값은 전체 창입니다.

타원 하나만 채우는 대신 채울 타원 여러 개의 목록을 한꺼번에 지정할 수도 있습니다. 프레임당 많은 타원을 그려야 할 때 이 방식이 훨씬 빠릅니다. `n`개의 타원을 채우려면 `"rect"`를 `4행 × n열` 행렬로 제공하며, 각 열이 타원 하나를 지정합니다. 예를 들어 `rect(1,5)`는 5번째 타원의 왼쪽 경계, `rect(2,5)`는 5번째 타원의 위쪽 경계, `rect(3,5)`는 5번째 타원의 오른쪽 경계, `rect(4,5)`는 5번째 타원의 아래쪽 경계입니다.

각 타원에 서로 다른 색상을 적용하려면 `"color"`를 `3행 × n열` 또는 `4행 × n열` 행렬로 제공하며, `i`번째 열이 `i`번째 타원의 색상을 지정합니다.

선택적 매개변수 `'perfectUpToMaxDiameter'`를 사용하면 채워진 타원이 완벽한 모양으로 그려져야 하는 최대 지름을 픽셀 단위로 지정할 수 있습니다. 기본값에서는 최대 지름이 전체 디스플레이 크기로 설정되므로 모든 타원이 완벽하게 그려지지만, 속도 저하가 발생할 수 있습니다. 그릴 타원이 특정 지름을 절대 넘지 않는다는 것을 알고 있다면, `'perfectUpToMaxDiameter'`를 통해 해당 지름을 힌트로 제공하여 채워진 타원을 그릴 때 잠재적인 속도 향상을 얻을 수 있습니다.

### 관련 항목 (See also)

[FrameOval](FrameOval.md)
