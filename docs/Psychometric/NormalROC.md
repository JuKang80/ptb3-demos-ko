# NormalROC — 두 정규분포의 ROC 곡선 해석적 생성

> 📘 원문 번역본: [NormalROC — 원문 충실 번역](../../docs-full-ko/Psychometric/NormalROC.md)

신호와 잡음 정규분포의 평균·분산과 로그 의사결정 기준 벡터 `logbetas`를 받아 `log(l(x)) > logbetas` 영역을 해석적으로 풀어 ROC 곡선 좌표를 계산합니다.

## 자주 쓰는 예시

```matlab
% 신호 N(1.5, 1), 잡음 N(0, 1)에 대한 ROC 곡선 생성 및 AUC 계산
logbetas = linspace(-4, 4, 41)';
ROC = NormalROC(logbetas, 1.5, 1, 0, 1);
area = AreaUnderROC(ROC);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `logbetas` | 자연로그 우도비 의사결정 기준 벡터 (`log(beta)`) | 생략 불가 |
| `us` | 신호(signal) 정규분포의 평균 | 생략 불가 |
| `vars` | 신호(signal) 정규분포의 **분산** | 생략 불가 |
| `un` | 잡음(noise) 정규분포의 평균 | 생략 불가 |
| `varn` | 잡음(noise) 정규분포의 **분산** | 생략 불가 |

반환값 `ROC`는 `length(logbetas) × 2` 행렬로, 1열이 적중률(`HitRate`), 2열이 오경보율(`FalseAlarmRate`)입니다.

## 주의할 점

- 공식 문서에 **충분히 검증되지 않아 오류가 있을 수 있으며 일부 몬테카를로 시뮬레이션과 불일치한 사례가 있다**는 경고가 명시되어 있습니다. 특히 두 분산이 다른 경우(`vars ~= varn`)에는 수치 시뮬레이션이나 별도 검산으로 결과를 확인합니다.
- 인자 순서가 **신호(`us`, `vars`) 먼저, 잡음(`un`, `varn`) 나중**으로 `NormLikelyRatio`·`NormLogLikelyRatio`와 반대입니다. `un > us`이면 내부에서 두 분포를 자동으로 맞바꿉니다.

---
<sub>출처: [psychtoolbox.org/docs/NormalROC](https://psychtoolbox.org/docs/NormalROC) · 확인: 2026-12-26 · 관련: [AreaUnderROC](AreaUnderROC.md), [NormLikelyRatio](NormLikelyRatio.md), [NormLogLikelyRatio](NormLogLikelyRatio.md), [ComputeOptimalBeta](ComputeOptimalBeta.md), [NormalCumulative](../PsychProbability/NormalCumulative.md)</sub>
