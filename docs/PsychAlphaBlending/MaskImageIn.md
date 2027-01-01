# MaskImageIn — 0 픽셀은 투명하게, 나머지 영역은 불투명하게 마스킹

> 📘 원문 번역본: [MaskImageIn — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/MaskImageIn.md)

이미지 행렬에서 값이 `0`인 픽셀은 완전 투명하게 만들고, `0`이 아닌 픽셀은 지정한 불투명도로 설정한 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
maskedImg = MaskImageIn(stimulusImage);
semiMaskedImg = MaskImageIn(stimulusImage, 128);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `m` | 알파 평면을 설정할 원본 이미지 행렬 | 필수 |
| `alphaIn` | `0`이 아닌 픽셀에 부여할 알파(불투명도) 값 (`0~255`) | `255` (완전 불투명) |

## 주의할 점

- 배경이 `0`(검정)인 이미지에서 배경만 투명하게 제거하고 자극 본체만 화면에 남기고 싶을 때 유용합니다.
- 반대로 `0` 픽셀을 불투명하게 두고 `0`이 아닌 픽셀을 투명하게 뚫으려면 `MaskImageOut`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MaskImageIn](https://psychtoolbox.org/docs/MaskImageIn) · 확인: 2026-12-26 · 관련: [MaskImageOut](MaskImageOut.md), [SetImageAlpha](SetImageAlpha.md), [AlphaImageDemo](../PsychDemos/AlphaImageDemo.md)</sub>
