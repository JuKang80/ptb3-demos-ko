# FitWeibTAFC — TAFC 데이터에 Weibull 심리측정 함수 최대우도 적합

> 📘 원문 번역본: [FitWeibTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/FitWeibTAFC.md)

2AFC(TAFC) 실험 데이터에 Weibull 함수의 `alpha`와 `beta`를 최대우도법(MLE)으로 동시 적합하고 92% 정답 역치를 계산합니다.

## 자주 쓰는 예시

```matlab
% 기본 초기값으로 alpha, beta 및 92% 정답 역치 추정
inputs   = [0.05; 0.1; 0.2; 0.4; 0.8];
nCorrect = [10; 13; 17; 19; 20];
nError   = [10; 7; 3; 1; 0];
[alpha, beta, thresh92] = FitWeibTAFC(inputs, nCorrect, nError);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inputs` | 입력 자극 수준 열 벡터 | 생략 불가 |
| `nCorrect` | 각 입력 수준에서의 정답(Yes) 횟수 열 벡터 | 생략 불가 |
| `nError` | 각 입력 수준에서의 오답(No) 횟수 열 벡터 | 생략 불가 |
| `alpha0` | `alpha` 초기 추정값 | `mean(inputs)` 사용 |
| `beta0` | `beta` 초기 추정값 | 선형 기울기 부호에 따라 `+3.5` 또는 `-3.5` (`[]` 전달 시 `3.5`) |

반환값 `[alpha, beta, thresh92]`는 추정된 Weibull `alpha`, `beta`와 `FindThreshWeibTAFC(0.92, alpha, beta)`로 구한 92% 정답 역치입니다.

## 주의할 점

- MATLAB **Optimization Toolbox**(`fminunc`)가 필요하며, 공식 문서 기준으로 GNU Octave는 아직 지원하지 않습니다.
- 내부에서 선형 회귀로 초기 기울기 방향을 추정하므로 `inputs`, `nCorrect`, `nError`는 **열 벡터**로 전달해야 합니다. 다른 정답률(예: 75%·82%) 역치가 필요하면 반환된 `alpha`, `beta`를 `FindThreshWeibTAFC`에 넘겨 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/FitWeibTAFC](https://psychtoolbox.org/docs/FitWeibTAFC) · 확인: 2026-12-26 · 관련: [FitWeibAlphTAFC](FitWeibAlphTAFC.md), [FitWeibYN](FitWeibYN.md), [FitCumNormYN](FitCumNormYN.md), [FitLogitYN](FitLogitYN.md), [ComputeWeibTAFC](ComputeWeibTAFC.md), [FindThreshWeibTAFC](FindThreshWeibTAFC.md)</sub>
