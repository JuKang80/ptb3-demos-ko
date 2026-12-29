# Screen('FrameOval') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FrameOval
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FrameOval') — 사각형에 내접하는 타원·원 테두리 그리기](../../docs/Screen/FrameOval.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FrameOval', windowPtr [, color] [, rect] [, penWidth] [, penHeight] [, penMode]);
```

`"rect"` 안에 내접하는 타원(oval)의 외곽선을 그립니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터)이며, 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT에서 흰색을 생성합니다. `"rect"`의 기본값은 전체 창입니다.

기본 펜 크기는 `(1, 1)`입니다. `penMode` 인자는 무시됩니다. `penWidth`는 `penHeight`와 같아야 합니다. 서로 다른 값이 주어지면 `FrameOval`은 두 값 중 최댓값을 선택합니다. 원형이 아닌 타원에서는 펜 두께가 균일하지 않으며, 이는 알려진 제약 사항입니다.

타원 하나만 그리는 대신 그릴 타원 여러 개의 목록을 한꺼번에 지정할 수도 있습니다. 프레임당 많은 타원을 그려야 할 때 이 방식이 더 빠릅니다. `n`개의 타원을 그리려면 `"rect"`를 `4행 × n열` 행렬로 제공하며, 각 열이 타원 하나를 지정합니다. 예를 들어 `rect(1,5)`는 5번째 타원의 왼쪽 경계, `rect(2,5)`는 5번째 타원의 위쪽 경계, `rect(3,5)`는 5번째 타원의 오른쪽 경계, `rect(4,5)`는 5번째 타원의 아래쪽 경계입니다.

각 타원에 서로 다른 색상을 적용하려면 `"color"`를 `3행 × n열` 또는 `4행 × n열` 행렬로 제공하며, `i`번째 열이 `i`번째 타원의 색상을 지정합니다.

여러 타원을 한 번에 그릴 때는 `penHeight`와 `penMode` 인자가 모두 완전히 무시됩니다. `penWidth` 인자가 그려지는 각 타원의 선 두께를 정의합니다. 모든 타원에 공통된 단일 `penWidth`를 지정하거나, 타원별 `penWidth`를 제공할 수 있습니다.

### 관련 항목 (See also)

[FillOval](FillOval.md)
