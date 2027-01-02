# FitGammaDemo — 측정 감마 데이터에 함수 피팅 데모

> 📘 원문 번역본: [FitGammaDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FitGammaDemo.md)

`FitGamma`로 측정된 디스플레이 감마 데이터에 여러 함수를 맞추는(fitting) 방법을 보여 주는 스크립트입니다. 보정(calibration) 스크립트에서 전체 감마 테이블을 생성하고 역변환하는 흐름을 확인할 수 있습니다.

## 자주 쓰는 예시

```matlab
FitGammaDemo;  % 내장 예시 감마 데이터에 단순·확장 거듭제곱 및 여러 모델 피팅 결과를 그래프로 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 스크립트 | — |

## 주의할 점

- 내부에서 호출하는 `FitGamma`는 MATLAB Optimization Toolbox가 필요합니다.
- `FitGamma`는 다소 구식이며, 실제 보정 작업에서는 더 많은 피팅 옵션을 제공하는 `CalibrateFitGamma`(보정 구조체 연동)와 `RefitCalGamma`를 주로 사용합니다.
- 스크립트 시작 시 `clear; close all`을 실행하므로 작업 공간 변수를 미리 저장해 두어야 합니다. 파일 위치는 `Psychtoolbox/PsychDemos/FitGammaDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FitGammaDemo](https://psychtoolbox.org/docs/FitGammaDemo) · 확인: 2026-12-26 · 관련: [LoadNormalizedGammaTable](../Screen/LoadNormalizedGammaTable.md), [ReadNormalizedGammaTable](../Screen/ReadNormalizedGammaTable.md)</sub>
