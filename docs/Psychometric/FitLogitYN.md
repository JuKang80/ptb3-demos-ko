# FitLogitYN — Yes-No 데이터에 로지스틱 함수 적합 및 50% 역치 계산

> 📘 원문 번역본: [FitLogitYN — 원문 충실 번역](../../docs-full-ko/Psychometric/FitLogitYN.md)

Yes-No 실험의 응답 횟수 데이터(`inputs`, `nYes`, `nNo`)에 로지스틱 함수 `pYes = 1 / (1 + 10^-(a*inputs + b))`를 해석적으로 적합하고 50% 역치까지 함께 구합니다.

## 자주 쓰는 예시

```matlab
% Yes/No 응답 횟수에서 로지스틱 매개변수와 50% 역치 추정
inputs = [0.1; 0.2; 0.3; 0.4; 0.5];
nYes   = [2; 5; 10; 16; 19];
nNo    = [18; 15; 10; 4; 1];
[a, b, thresh50] = FitLogitYN(inputs, nYes, nNo);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inputs` | 입력 자극 수준 열 벡터 | 생략 불가 |
| `nYes` | 각 수준에서의 Yes 반응 횟수 열 벡터 | 생략 불가 |
| `nNo` | 각 수준에서의 No 반응 횟수 열 벡터 | 생략 불가 |

반환값 `[a, b, thresh50]`은 적합된 로지스틱 기울기 `a`, 절편 `b`, 그리고 `InvertLogistic(0.5, a, b)`로 계산한 50% 역치입니다.

## 주의할 점

- Optimization Toolbox 없이 빠르게 적합할 수 있어 교육용·임시 확인용으로 적합합니다. 정밀한 최대우도(MLE) 추정이 필요하면 `FitWeibYN`이나 `FitCumNormYN`을 사용합니다.
- `nYes + nNo == 0`인 수준은 자동으로 제외하며, 유효한 시행이 하나도 없으면 오류를 발생시킵니다. 내부적으로 `FitLogistic`을 호출하므로 입력은 열 벡터로 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/FitLogitYN](https://psychtoolbox.org/docs/FitLogitYN) · 확인: 2026-12-26 · 관련: [FitLogistic](FitLogistic.md), [ComputeLogistic](ComputeLogistic.md), [InvertLogistic](InvertLogistic.md), [FitWeibYN](FitWeibYN.md), [FitCumNormYN](FitCumNormYN.md)</sub>
