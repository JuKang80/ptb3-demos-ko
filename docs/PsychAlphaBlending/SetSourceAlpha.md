# SetSourceAlpha — 소스 블렌딩 팩터에 맞춰 알파 값 자동 삽입

> 📘 원문 번역본: [SetSourceAlpha — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/SetSourceAlpha.md)

지정한 OpenGL 소스 블렌딩 팩터(`sourceFactorStr`)로 블렌딩할 때 원하는 `alpha` 값이 소스 알파로 적용되도록, 소스 또는 대상 이미지의 적절한 채널에 `alpha`를 삽입해 반환합니다.

## 자주 쓰는 예시

```matlab
[newSrc, newDst] = SetSourceAlpha('GL_SRC_ALPHA', 128, sourceImage, destinationImage);
blendedImage = AlphaBlend('GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA', newSrc, newDst);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sourceFactorStr` | 소스 알파 선택 규칙을 지정하는 OpenGL 블렌딩 팩터 문자열 | 필수 |
| `alpha` | 소스 알파로 사용되도록 삽입할 알파 값 (`0~255` 스칼라 또는 2D 행렬) | 필수 |
| `sourceImage` | 소스 이미지 행렬 | 필수 |
| `destinationImage` | 대상 이미지 행렬 | 필수 |

## 주의할 점

- 주로 OpenGL 알파 블렌딩 정밀도를 테스트할 때 사용하며, 반환되는 소스·대상 행렬 두 개를 모두 받아 후속 블렌딩에 전달해야 합니다.
- 소스 팩터와 대상 팩터가 **같은 알파 평면(예: 둘 다 `GL_SRC_ALPHA`)을 공유하는 조합**에서는 `SetSourceAlpha`와 `SetDestinationAlpha`가 서로의 알파 설정을 덮어쓰므로 팩터 조합과 호출 순서에 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/SetSourceAlpha](https://psychtoolbox.org/docs/SetSourceAlpha) · 확인: 2026-12-26 · 관련: [SetDestinationAlpha](SetDestinationAlpha.md), [AlphaBlend](AlphaBlend.md), [AlphaSourceTerm](AlphaSourceTerm.md)</sub>
