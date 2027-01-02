# FastMaskedNoiseDemo — 원형 조리개로 노이즈 패치 빠르게 그리기 데모

> 📘 원문 번역본: [FastMaskedNoiseDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FastMaskedNoiseDemo.md)

매 프레임 무작위 노이즈 패치를 실시간 생성해 알파 블렌딩 원형 조리개(aperture)를 통해 빠르게 그리는 데모입니다. 최신 GPU에서는 텍스처 확대와 조리개 마스킹 비용이 거의 없어 마스킹 없는 `FastNoiseDemo`와 거의 동일한 속도로 동작합니다.

## 자주 쓰는 예시

```matlab
FastMaskedNoiseDemo;            % 기본값(패치 1개, 128x128px, 배율 1)으로 실행
FastMaskedNoiseDemo(4, 128, 2); % 128x128 노이즈 패치 4개를 2배 확대해 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numRects` | 매 프레임 생성해 그릴 무작위 노이즈 패치 개수 | `1` |
| `rectSize` | 생성할 정사각형 노이즈 이미지 크기(`rectSize`×`rectSize` 픽셀) | `128` |
| `scale` | 그리기 배율(최근접 이웃 보간으로 픽셀 복제 확대) | `1` |

## 주의할 점

- 노이즈 픽셀 값들의 통계적 독립성을 보존하기 위해 이중선형 필터링 대신 최근접 이웃(nearest neighbour) 필터로 확대합니다.
- 조리개 `Texture`는 GPU VRAM에 캐시되므로 실제 프레임 속도는 화면 크기나 마스킹보다 MATLAB이 새 무작위 행렬을 생성하는 CPU 속도에 주로 제한됩니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/FastMaskedNoiseDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FastMaskedNoiseDemo](https://psychtoolbox.org/docs/FastMaskedNoiseDemo) · 확인: 2026-12-26 · 관련: [FastNoiseDemo](FastNoiseDemo.md), [FastFilteredNoiseDemo](FastFilteredNoiseDemo.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
