# AlphaBlend — OpenGL 알파 블렌딩 결과 MATLAB 시뮬레이션

> 📘 원문 번역본: [AlphaBlend — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/AlphaBlend.md)

`Screen`이 온스크린 창에서 수행하는 OpenGL 알파 블렌딩 결과를 MATLAB 행렬 연산으로 시뮬레이션해 합성 이미지 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
srcFactor = 'GL_SRC_ALPHA';
dstFactor = 'GL_ONE_MINUS_SRC_ALPHA';
newImage = AlphaBlend(srcFactor, dstFactor, sourceImage, destinationImage);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sourceFactorStr` | 소스 이미지에 적용할 OpenGL 알파 블렌딩 팩터 문자열 (예: `'GL_SRC_ALPHA'`) | 필수 |
| `destinationFactorStr` | 대상 이미지에 적용할 OpenGL 알파 블렌딩 팩터 문자열 (예: `'GL_ONE_MINUS_SRC_ALPHA'`) | 필수 |
| `sourceImage` | 새로 그려지는 소스 이미지 행렬 | 필수 |
| `destinationImage` | 기존에 그려져 있는 대상 이미지 행렬 | 필수 |

## 주의할 점

- 실제 화면 렌더링에는 `Screen('BlendFunction', window, ...)`을 사용하며, `AlphaBlend`는 그 결과를 오프라인 행렬 연산으로 검증·시뮬레이션할 때 활용합니다.
- 블렌딩 팩터는 `'GL_ZERO'`, `'GL_ONE'`, `'GL_SRC_ALPHA'`, `'GL_ONE_MINUS_SRC_ALPHA'` 같은 OpenGL 상수 문자열로 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaBlend](https://psychtoolbox.org/docs/AlphaBlend) · 확인: 2026-12-26 · 관련: [AlphaSourceTerm](AlphaSourceTerm.md), [AlphaDestinationTerm](AlphaDestinationTerm.md), [AlphaSum](AlphaSum.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
