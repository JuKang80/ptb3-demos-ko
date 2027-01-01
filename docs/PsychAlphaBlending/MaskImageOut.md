# MaskImageOut — 0 픽셀은 불투명하게, 나머지 영역은 투명하게 마스킹

> 📘 원문 번역본: [MaskImageOut — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/MaskImageOut.md)

이미지 행렬에서 값이 `0`인 픽셀은 불투명하게 만들고, `0`이 아닌 픽셀은 완전 투명하게 설정해 콘텐츠 영역을 비워 낸 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
apertureMask = MaskImageOut(circleImage);
semiApertureMask = MaskImageOut(circleImage, 180);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `m` | 알파 평면을 설정할 원본 이미지 행렬 | 필수 |
| `alphaIn` | 값이 `0`인 픽셀에 부여할 알파(불투명도) 값 (`0~255`) | `255` (완전 불투명) |

## 주의할 점

- 특정 도형 영역만 투명한 구멍(aperture)으로 만들어 뒤쪽 배경이나 자극이 비쳐 보이게 할 때 유용합니다.
- 반대로 `0` 픽셀을 투명하게, `0`이 아닌 픽셀을 불투명하게 남기려면 `MaskImageIn`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MaskImageOut](https://psychtoolbox.org/docs/MaskImageOut) · 확인: 2026-12-26 · 관련: [MaskImageIn](MaskImageIn.md), [SetImageAlpha](SetImageAlpha.md), [AlphaImageDemo](../PsychDemos/AlphaImageDemo.md)</sub>
