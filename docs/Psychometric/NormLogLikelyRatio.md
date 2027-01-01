# NormLogLikelyRatio — 두 정규분포의 로그 우도비 log(l(x)) 계산

> 📘 원문 번역본: [NormLogLikelyRatio — 원문 충실 번역](../../docs-full-ko/Psychometric/NormLogLikelyRatio.md)

단변량 정규분포를 따르는 신호 분포와 잡음 분포에 대해 관측값 `x`에서의 자연로그 우도비 `log(l(x))`와 각 로그 확률밀도를 계산합니다.

## 자주 쓰는 예시

```matlab
% 잡음 N(0, 1)과 신호 N(1.5, 1)에 대한 로그 우도비 계산
x = linspace(-2, 4, 100);
[loglikelyr, loglikelys, loglikelyn] = NormLogLikelyRatio(x, 0, 1, 1.5, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 로그 우도비를 평가할 관측값(스칼라, 벡터 또는 행렬) | 생략 불가 |
| `un` | 잡음(noise) 정규분포의 평균 | 생략 불가 |
| `varn` | 잡음(noise) 정규분포의 **분산** | 생략 불가 |
| `us` | 신호(signal) 정규분포의 평균 | 생략 불가 |
| `vars` | 신호(signal) 정규분포의 **분산** | 생략 불가 |

반환값 `[loglikelyr, loglikelys, loglikelyn]`은 자연로그(`log`)를 취한 우도비, 신호 확률밀도, 잡음 확률밀도입니다.

## 주의할 점

- `NormLikelyRatio`와 마찬가지로 **잡음(`un`, `varn`) 먼저, 신호(`us`, `vars`) 나중** 순서이며, 표준편차가 아니라 **분산**을 입력합니다.
- 내부적으로 `NormLikelyRatio` 결과를 계산한 뒤 `log`를 취하므로, 밀도가 부동소수점 0으로 언더플로되는 극단 구간에서는 `-Inf`나 `NaN`이 발생할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/NormLogLikelyRatio](https://psychtoolbox.org/docs/NormLogLikelyRatio) · 확인: 2026-12-26 · 관련: [NormLikelyRatio](NormLikelyRatio.md), [NormalROC](NormalROC.md), [ComputeOptimalBeta](ComputeOptimalBeta.md), [NormalPDF](../PsychProbability/NormalPDF.md)</sub>
