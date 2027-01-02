# RenderDemo — CIE xyY 색 패치 보정 렌더링 4단계 데모

> 📘 원문 번역본: [RenderDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/RenderDemo.md)

보정 파일(`cal`)을 바탕으로 원하는 CIE `xyY` 좌표의 균일한 색 패치를 생성·표시하는 보정 인터페이스를 4단계로 보여 주는 데모입니다. 순수 MATLAB 감마 보정(데모 1)과 역감마 CLUT 선형화(데모 2)에서 시작해 GPU 하드웨어 가속 `XYZ`·`xyY` 자동 변환(데모 3·4)까지 단계별로 시연합니다.

## 자주 쓰는 예시

```matlab
RenderDemo;  % 기본 PTB 데모 보정 파일로 CIE xyY 색 패치 4단계 렌더링 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 PTB 데모 보정 파일을 불러와 4단계 렌더링 데모 실행 | — |

## 주의할 점

- 데모 1에서 감마 보정 RGB(`[0, 1]`)에 `0`이나 `1`이 포함되면 요청한 `xyY` 좌표가 디스플레이 색역(gamut) 밖일 수 있으며, MATLAB figure 창과 보정 시 사용한 감마 표를 불러온 PTB 온스크린 창을 차례로 표시합니다.
- 데모 2는 `SensorToSettings` 대신 GPU 역감마 CLUT로 선형화된 디스플레이에 제시하며, 데모 3(`XYZ`)·데모 4(`xyY`)는 모든 색 공간 변환과 보정을 `Screen` 하드웨어 가속으로 자동 수행하므로 NVIDIA GeForce 8000 이상, AMD Radeon X1000 이상 또는 Intel HD 그래픽 카드가 필요합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/RenderDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/RenderDemo](https://psychtoolbox.org/docs/RenderDemo) · 확인: 2026-12-26 · 관련: [CalDemo](CalDemo.md), [FitGammaDemo](FitGammaDemo.md), [LoadNormalizedGammaTable](../Screen/LoadNormalizedGammaTable.md)</sub>
