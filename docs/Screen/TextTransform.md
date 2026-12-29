# Screen('TextTransform') — 텍스트 2D 아핀 변환 행렬 조회 및 설정

> 📘 원문 번역본: [Screen('TextTransform') — 원문 충실 번역](../../docs-full-ko/Screen/TextTransform.md)

지정한 창 `windowPtr`에 그려지는 텍스트에 적용할 `2×3` 2D 아핀 변환(affine transformation) 행렬을 조회하거나 설정하고, 이전 행렬 `oldMatrix`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldMatrix = Screen('TextTransform', window);       % 현재 텍스트 변환 행렬 조회
shearMatrix = [1, 0.2, 0; 0, 1, 0];                % 2x3 행렬 ([xx, xy, tx; yx, yy, ty])
Screen('TextTransform', window, shearMatrix);      % 텍스트에 2D 아핀 변환 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 아핀 변환을 조회·설정할 대상 창 핸들 | 생략 불가 |
| `newMatrix` | 적용할 `2×3` 아핀 변환 행렬(앞 2열은 `2×2` 선형 변환, 3열은 `tx`·`ty` 평행이동) | 현재 변환 행렬만 조회 |

기본값은 항등 변환 행렬(identity transformation matrix)이며, 별도로 설정하지 않으면 아핀 변환을 적용하지 않습니다.

## 주의할 점

- 모든 텍스트 렌더러가 아핀 변환을 지원하지는 않으며, 미지원 렌더러에서는 설정이 경고 없이 조용히 무시됩니다(표준 FTGL 렌더러만 의미 있는 수준으로 지원하며 구형 Apple CoreText 렌더러는 제한적이고 성능 저하가 큽니다).
- 항등 행렬이 아닌 변환을 적용하면 `Screen('TextBounds')` 경계 사각형과 텍스트 배치 정밀도가 떨어지고, 렌더러마다 결과가 일관되지 않을 수 있습니다.
- 대부분의 경우 텍스트에만 개별 변환을 적용하기보다 Psychtoolbox 이미지 처리 파이프라인의 범용 기하학적 자극 후처리를 사용하는 편이 정확하고 일관됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextTransform](https://psychtoolbox.org/docs/Screen-TextTransform) · 확인: 2026-12-24 · 관련: [TextBounds](TextBounds.md), [TextSize](TextSize.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [TextColor](TextColor.md), [TextBackgroundColor](TextBackgroundColor.md), [Preference](Preference.md)</sub>
