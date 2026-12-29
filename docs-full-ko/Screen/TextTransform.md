# Screen('TextTransform') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextTransform
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextTransform') — 텍스트 2D 아핀 변환 행렬 조회 및 설정](../../docs/Screen/TextTransform.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldMatrix = Screen('TextTransform', windowPtr [, newMatrix]);
```

그려지는 텍스트에 적용할 2D 아핀 변환(affine transformation)을 정의하는 2D 행렬을 조회하거나 지정합니다.

`'windowPtr'`는 아핀 변환을 지정하거나 조회할 대상 창의 핸들입니다.

`'newMatrix'`는 새로 지정할 선택적 `2x3` 아핀 변환 행렬입니다.

`'oldMatrix'`는 현재 지정되어 있는 `2x3` 아핀 변환 행렬입니다.

처음 2개 열은 `2x2` 선형 변환 행렬을 나타내고, 3번째 열은 `tx`, `ty` 평행 이동(translation)을 나타냅니다:

```text
[ xx, xy, tx ]
[ yx, yy, ty ]
```

아핀 변환 행렬의 기본값은 단위 변환 행렬(identity transformation matrix)입니다. 즉, 기본적으로 창에는 어떠한 아핀 변환도 적용되지 않습니다.

모든 텍스트 렌더러가 텍스트에 대한 아핀 변환 적용을 지원하는 것은 아닙니다. 렌더러가 아핀 변환을 지원하지 않으면 텍스트를 그릴 때 선택된 아핀 변환이 조용히 무시됩니다. 2016년 2월 기준으로 표준 FTGL 텍스트 렌더러만 의미 있는 수준의 아핀 변환을 지원합니다. 레거시 Apple OSX CoreText 렌더러는 다소 불완전하고 제한적인 방식으로만 변환을 지원하며 성능도 크게 저하됩니다.

단위 행렬이 아닌 아핀 변환을 적용하면 `Screen('TextBounds')`가 반환하는 텍스트 경계 상자(bounding box)의 정밀도가 떨어질 수 있으며, 텍스트 위치 지정(positioning) 또한 부정확해질 수 있습니다. 텍스트 렌더러에 따라 텍스트 위치와 경계 상자에 대해 일관되지 않은 결과를 반환할 수 있습니다.

대부분의 경우에는 Psychtoolbox 이미지 처리 파이프라인(image processing pipeline)의 범용 기하학적 자극 후처리(post-processing) 기능을 사용하여 텍스트와 다른 시각 콘텐츠에 기하학적 변환을 적용하는 것이 더 좋습니다. 이렇게 하면 이해하기 쉬운 좌표계에서 정확한 텍스트 위치 지정과 경계 상자 계산 등을 그대로 유지하면서, 후처리 단계에서 텍스트와 다른 시각 자극 콘텐츠 모두에 일관된 변환을 적용할 수 있습니다.

### 관련 항목 (See also)

[TextBounds](TextBounds.md), [TextSize](TextSize.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [TextColor](TextColor.md), [TextBackgroundColor](TextBackgroundColor.md), [Preference](Preference.md)
