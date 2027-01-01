# NormLikelyRatio — 두 정규분포의 우도비 l(x) 계산

> 📘 원문 번역본: [NormLikelyRatio — 원문 충실 번역](../../docs-full-ko/Psychometric/NormLikelyRatio.md)

단변량 정규분포를 따르는 신호 분포와 잡음 분포에 대해 관측값 `x`에서의 우도비 `l(x) = f_signal(x) / f_noise(x)`와 각 확률밀도를 계산합니다.

## 자주 쓰는 예시

```matlab
% 잡음 N(0, 1)과 신호 N(1.5, 1)에 대한 관측값별 우도비 계산
x = linspace(-2, 4, 100);
[likelyr, likelys, likelyn] = NormLikelyRatio(x, 0, 1, 1.5, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 우도비를 평가할 관측값(스칼라, 벡터 또는 행렬) | 생략 불가 |
| `un` | 잡음(noise) 정규분포의 평균 | 생략 불가 |
| `varn` | 잡음(noise) 정규분포의 **분산** | 생략 불가 |
| `us` | 신호(signal) 정규분포의 평균 | 생략 불가 |
| `vars` | 신호(signal) 정규분포의 **분산** | 생략 불가 |

반환값 `[likelyr, likelys, likelyn]`은 우도비(`likelys ./ likelyn`), 신호 분포 확률밀도, 잡음 분포 확률밀도입니다.

## 주의할 점

- 인자 순서가 **잡음(`un`, `varn`) 먼저, 신호(`us`, `vars`) 나중**입니다. `NormalROC`와 순서가 반대이므로 혼동하지 않도록 주의합니다.
- `varn`과 `vars`는 표준편차가 아니라 **분산(variance)**을 전달해야 합니다. 극단적인 `x`에서 `likelyn`이 0으로 언더플로되면 `Inf`나 `NaN`이 나올 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/NormLikelyRatio](https://psychtoolbox.org/docs/NormLikelyRatio) · 확인: 2026-12-26 · 관련: [NormLogLikelyRatio](NormLogLikelyRatio.md), [NormalROC](NormalROC.md), [ComputeOptimalBeta](ComputeOptimalBeta.md), [NormalPDF](../PsychProbability/NormalPDF.md)</sub>
