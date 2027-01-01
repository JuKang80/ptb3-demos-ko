# SetImageAlpha — 이미지 행렬의 알파 평면 일괄 설정

> 📘 원문 번역본: [SetImageAlpha — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/SetImageAlpha.md)

입력 이미지 행렬의 알파(4번째) 평면을 지정한 `alpha` 값으로 설정한 RGBA 이미지 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
rgbaImage = SetImageAlpha(stimulusImage, 128);
texHandle = Screen('MakeTexture', window, rgbaImage);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `m` | 알파 평면을 설정할 2D(회색조) 또는 3D(RGB/RGBA) 이미지 행렬 | 필수 |
| `alpha` | 알파 평면에 대입할 스칼라 값 또는 이미지와 크기가 같은 2D 행렬 (`0~255`) | 필수 |

## 주의할 점

- 2D 회색조 행렬을 입력하면 RGB 3채널로 복제한 뒤 4번째 채널에 `alpha`를 채워 반환하며, 4차원 이상 행렬은 오류를 발생시킵니다.
- 픽셀 값이 `0`인지 여부에 따라 투명 마스크를 자동으로 만들고 싶으면 `MaskImageIn` 또는 `MaskImageOut`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SetImageAlpha](https://psychtoolbox.org/docs/SetImageAlpha) · 확인: 2026-12-26 · 관련: [MaskImageIn](MaskImageIn.md), [MaskImageOut](MaskImageOut.md), [AlphaBlend](AlphaBlend.md)</sub>
