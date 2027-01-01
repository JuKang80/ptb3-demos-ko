# FitCumNormYN — Yes-No 데이터에 누적 정규 심리측정 함수 적합

> 📘 원문 번역본: [FitCumNormYN — 원문 충실 번역](../../docs-full-ko/Psychometric/FitCumNormYN.md)

Yes-No 실험 데이터(`inputs`, `nYes`, `nNo`)에 누적 정규분포(cumulative normal) 함수를 최대우도법(MLE)으로 적합하고 평균과 분산을 추정합니다.

## 자주 쓰는 예시

```matlab
% 자극 강도별 Yes/No 시행 횟수로 누적 정규 모델 적합
inputs = [0.1; 0.2; 0.3; 0.4; 0.5];
nYes   = [2; 6; 11; 16; 19];
nNo    = [18; 14; 9; 4; 1];
[uEst, varEst] = FitCumNormYN(inputs, nYes, nNo);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inputs` | 각 조건의 입력 자극 수준 벡터 | 생략 불가 |
| `nYes` | 각 입력 수준에서의 Yes 반응 횟수 벡터 | 생략 불가 |
| `nNo` | 각 입력 수준에서의 No 반응 횟수 벡터 | 생략 불가 |

반환값 `[uEst, varEst]`는 적합된 누적 정규분포의 평균(`uEst`, 50% 역치)과 분산(`varEst`)입니다.

## 주의할 점

- MATLAB에서는 **Optimization Toolbox**(`fmincon`)가 필요합니다. GNU Octave에서는 Octave 6 이상과 Octave Forge `optim` 패키지 1.6.0 이상이 설치되어 있어야 동작합니다.
- 두 번째 반환값 `varEst`는 표준편차가 아니라 **분산(variance)**입니다. 표준편차가 필요하면 `sqrt(varEst)`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/FitCumNormYN](https://psychtoolbox.org/docs/FitCumNormYN) · 확인: 2026-12-26 · 관련: [FitWeibTAFC](FitWeibTAFC.md), [FitWeibYN](FitWeibYN.md), [FitWeibAlphTAFC](FitWeibAlphTAFC.md), [FitLogitYN](FitLogitYN.md), [NormalCumulative](../PsychProbability/NormalCumulative.md)</sub>
