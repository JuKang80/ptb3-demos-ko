# FitWeibAlphTAFC — 기울기(beta) 고정 TAFC Weibull 함수 적합

> 📘 원문 번역본: [FitWeibAlphTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/FitWeibAlphTAFC.md)

기울기 `beta0`를 고정한 상태에서 2AFC(TAFC) 심리측정 데이터에 Weibull 함수의 척도 매개변수 `alpha`만 최대우도법(MLE)으로 적합하고 92% 정답 역치를 계산합니다.

## 자주 쓰는 예시

```matlab
% 기울기 beta0 = 3.5로 고정하고 alpha 초기값은 자동([])으로 적합
inputs   = [0.05; 0.1; 0.2; 0.4; 0.8];
nCorrect = [11; 13; 16; 19; 20];
nError   = [9; 7; 4; 1; 0];
[alpha, beta, thresh92] = FitWeibAlphTAFC(inputs, nCorrect, nError, [], 3.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inputs` | 입력 자극 수준 벡터 | 생략 불가 |
| `nCorrect` | 각 입력 수준에서의 정답(Yes) 반응 횟수 벡터 | 생략 불가 |
| `nError` | 각 입력 수준에서의 오답(No) 반응 횟수 벡터 | 생략 불가 |
| `alpha0` | `alpha` 초기 추정값 (`[]` 전달 시 `mean(inputs)` 사용) | 생략 불가 (`[]`로 기본값 지정) |
| `beta0` | 고정할 Weibull 기울기 매개변수 | 생략 불가 |

반환값 `[alpha, beta, thresh92]`는 추정된 `alpha`, 고정된 `beta(= beta0)`, 그리고 `FindThreshWeibTAFC(0.92, alpha, beta)`로 구한 92% 정답 역치입니다.

## 주의할 점

- 내부에서 `fminunc`을 사용하므로 MATLAB **Optimization Toolbox**가 필요합니다.
- 기울기 `beta`까지 함께 자유 추정하려면 `FitWeibTAFC`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/FitWeibAlphTAFC](https://psychtoolbox.org/docs/FitWeibAlphTAFC) · 확인: 2026-12-26 · 관련: [FitWeibTAFC](FitWeibTAFC.md), [FitWeibYN](FitWeibYN.md), [FitCumNormYN](FitCumNormYN.md), [FitLogitYN](FitLogitYN.md), [FindThreshWeibTAFC](FindThreshWeibTAFC.md)</sub>
