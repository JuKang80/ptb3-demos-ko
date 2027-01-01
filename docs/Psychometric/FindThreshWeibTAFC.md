# FindThreshWeibTAFC — TAFC Weibull 함수에서 역치 계산

> 📘 원문 번역본: [FindThreshWeibTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/FindThreshWeibTAFC.md)

2AFC(TAFC) Weibull 심리측정 함수(`ComputeWeibTAFC`)를 역으로 풀어 지정한 정답 확률 `pCorrect`에 해당하는 자극 역치를 구합니다.

## 자주 쓰는 예시

```matlab
% alpha = 0.3, beta = 3.5 모델에서 75% 및 82% 정답 역치 계산
thresh75 = FindThreshWeibTAFC(0.75, 0.3, 3.5);
thresh82 = FindThreshWeibTAFC(0.82, 0.3, 3.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pCorrect` | 목표 정답 확률 (`0.5 < pCorrect < 1.0` 권장) | 생략 불가 |
| `alpha` | Weibull 척도 매개변수 | 생략 불가 |
| `beta` | Weibull 기울기 매개변수 | 생략 불가 |

반환값 `threshold`는 `alpha .* (-log(2 * (1 - pCorrect))).^(1 ./ beta)`로 계산한 역치 강도입니다.

## 주의할 점

- `pCorrect <= 0` 또는 `pCorrect > 1`이면 오류가 발생합니다. TAFC 모델은 우연 수준이 `0.5`이므로 실제로는 `0.5 < pCorrect < 1` 범위를 입력해야 유효한 실수 역치가 나옵니다.
- `pCorrect == 1`을 넣으면 내부 `log(0)` 때문에 `Inf`가 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/FindThreshWeibTAFC](https://psychtoolbox.org/docs/FindThreshWeibTAFC) · 확인: 2026-12-26 · 관련: [ComputeWeibTAFC](ComputeWeibTAFC.md), [FindAlphaWeibTAFC](FindAlphaWeibTAFC.md), [FitWeibTAFC](FitWeibTAFC.md), [FindThreshWeibYN](FindThreshWeibYN.md)</sub>
