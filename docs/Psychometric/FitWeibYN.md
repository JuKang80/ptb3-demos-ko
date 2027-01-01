# FitWeibYN — Yes-No 데이터에 Weibull 심리측정 함수 최대우도 적합

> 📘 원문 번역본: [FitWeibYN — 원문 충실 번역](../../docs-full-ko/Psychometric/FitWeibYN.md)

Yes-No 실험 데이터에 Weibull 함수의 `alpha`와 `beta`를 최대우도법(MLE)으로 적합하고 50% 반응 역치를 계산합니다.

## 자주 쓰는 예시

```matlab
% 기본 초기값으로 Yes-No Weibull 매개변수와 50% 역치 추정
inputs = [0.05; 0.1; 0.2; 0.4; 0.8];
nYes   = [1; 4; 10; 17; 19];
nNo    = [19; 16; 10; 3; 1];
[alpha, beta, thresh50] = FitWeibYN(inputs, nYes, nNo);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inputs` | 입력 자극 수준 열 벡터 | 생략 불가 |
| `nYes` | 각 입력 수준에서의 Yes 반응 횟수 열 벡터 | 생략 불가 |
| `nNo` | 각 입력 수준에서의 No 반응 횟수 열 벡터 | 생략 불가 |
| `alpha0` | `alpha` 초기 추정값 | `mean(inputs)` 사용 |
| `beta0` | `beta` 초기 추정값 | 선형 기울기 부호에 따라 `+3.5` 또는 `-3.5` (`[]` 전달 시 `3.5`) |
| `numFunCalls` | 구버전 호환용 최대 함수 호출 수 인자 | 기본 최적화 옵션 사용 |

반환값 `[alpha, beta, thresh50]`은 추정된 Weibull `alpha`, `beta`와 `FindThreshWeibYN(0.5, alpha, beta)`로 구한 50% 역치입니다.

## 주의할 점

- MATLAB **Optimization Toolbox**(`fminunc`)가 필요하며, 공식 문서 기준으로 GNU Octave는 아직 지원하지 않습니다.
- 내부에서 선형 회귀로 초기 기울기를 추정하므로 `inputs`, `nYes`, `nNo`는 **열 벡터**로 전달합니다. 6번째 인자 `numFunCalls`는 시그니처에 남아 있으나 최신 `fminunc` 경로에서는 실제로 적용되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/FitWeibYN](https://psychtoolbox.org/docs/FitWeibYN) · 확인: 2026-12-26 · 관련: [FitWeibTAFC](FitWeibTAFC.md), [FitWeibAlphTAFC](FitWeibAlphTAFC.md), [FitCumNormYN](FitCumNormYN.md), [FitLogitYN](FitLogitYN.md), [ComputeWeibYN](ComputeWeibYN.md), [FindThreshWeibYN](FindThreshWeibYN.md)</sub>
