# AlphaDestinationTerm — 알파 블렌딩의 대상(destination) 항 계산

> 📘 원문 번역본: [AlphaDestinationTerm — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/AlphaDestinationTerm.md)

OpenGL 알파 블렌딩 과정에서 대상 이미지 행렬에 지정한 블렌딩 팩터를 원소별로 곱한 결과를 시뮬레이션해 반환합니다.

## 자주 쓰는 예시

```matlab
srcTerm = AlphaSourceTerm('GL_SRC_ALPHA', sourceImage, destinationImage);
dstTerm = AlphaDestinationTerm('GL_ONE_MINUS_SRC_ALPHA', sourceImage, destinationImage);
blendedImage = AlphaSum(srcTerm, dstTerm);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `destinationFactorStr` | 적용할 OpenGL 대상 블렌딩 팩터 문자열 (예: `'GL_ZERO'`, `'GL_ONE_MINUS_SRC_ALPHA'`) | 필수 |
| `sourceMatrix` | 소스 이미지 행렬 (대상 팩터가 `GL_SRC_ALPHA` 등 소스 알파를 참조할 때 필요) | 필수 |
| `destinationMatrix` | 알파 팩터를 곱할 대상 이미지 행렬 | 필수 |

## 주의할 점

- 대상 블렌딩 팩터가 소스 이미지의 알파 값을 참조할 수 있으므로, 대상 항만 계산할 때도 `sourceMatrix`를 함께 전달해야 합니다.
- `AlphaDestinationTerm`은 64비트 배정밀도 부동소수점으로 계산하는 반면, 실제 OpenGL 렌더러는 알파 값이 `0`과 `1`(`Screen` 기준 `255`)일 때만 완벽한 정밀도를 보장하므로 **OpenGL 결과와 최대 1비트 정밀도 손실 차이**가 발생할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaDestinationTerm](https://psychtoolbox.org/docs/AlphaDestinationTerm) · 확인: 2026-12-26 · 관련: [AlphaSourceTerm](AlphaSourceTerm.md), [AlphaBlend](AlphaBlend.md), [AlphaSum](AlphaSum.md)</sub>
