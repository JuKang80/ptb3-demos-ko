# AlphaTimes — 이미지 행렬과 알파 값 원소별 곱셈

> 📘 원문 번역본: [AlphaTimes — 원문 충실 번역](../../docs-full-ko/PsychAlphaBlending/AlphaTimes.md)

`Screen` 알파 블렌딩 규칙에 맞춰 이미지 행렬에 스칼라 또는 알파 평면 행렬을 원소별로 곱해 반환합니다.

## 자주 쓰는 예시

```matlab
halfAlpha = 128;
scaledImage = AlphaTimes(sourceImage, halfAlpha);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mat1` | 알파 값을 곱할 대상 이미지 행렬 | 필수 |
| `alpha` | 스칼라 값 또는 `mat1`과 가로·세로(x, y) 크기가 같은 알파 평면 행렬 (`0~255` 기준) | 필수 |

## 주의할 점

- 내부적으로 `alpha / 255` 비율을 적용해 원소별 곱셈을 계산하므로, `alpha`는 `0~1`이 아니라 `0~255` 범위로 전달합니다.
- `alpha`를 2D 알파 평면 행렬로 전달할 때는 반드시 `mat1`의 x, y 차원(행·열 크기)과 일치해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaTimes](https://psychtoolbox.org/docs/AlphaTimes) · 확인: 2026-12-26 · 관련: [AlphaSum](AlphaSum.md), [AlphaBlend](AlphaBlend.md), [SetImageAlpha](SetImageAlpha.md)</sub>
