# AlphaSum — 알파 블렌딩 소스·대상 항 합산 및 클램핑

> 📘 원문 번역본: [AlphaSum — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/AlphaSum.md)

알파 팩터가 적용된 두 이미지 항을 `Screen`의 OpenGL 알파 블렌딩 방식에 맞게 더하고 최대값을 `255`로 클램핑해 반환합니다.

## 자주 쓰는 예시

```matlab
srcTerm = AlphaSourceTerm('GL_SRC_ALPHA', sourceImage, destinationImage);
dstTerm = AlphaDestinationTerm('GL_ONE_MINUS_SRC_ALPHA', sourceImage, destinationImage);
sumImage = AlphaSum(srcTerm, dstTerm);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `image1` | 알파 팩터가 적용된 첫 번째 이미지 행렬 (예: 소스 항) | 필수 |
| `image2` | 알파 팩터가 적용된 두 번째 이미지 행렬 (예: 대상 항) | 필수 |

## 주의할 점

- `AlphaSourceTerm`과 `AlphaDestinationTerm`으로 계산한 두 항을 결합할 때 사용하며, 두 입력 행렬의 크기가 같아야 합니다.
- 합산 결과가 `255`를 초과하는 픽셀은 OpenGL 8비트 색상 범위와 동일하게 `255`로 클램핑(clamp)합니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaSum](https://psychtoolbox.org/docs/AlphaSum) · 확인: 2026-12-26 · 관련: [AlphaSourceTerm](AlphaSourceTerm.md), [AlphaDestinationTerm](AlphaDestinationTerm.md), [AlphaBlend](AlphaBlend.md)</sub>
