# FindAlphaWeibTAFC — 목표 역치에 맞는 TAFC Weibull alpha 계산

> 📘 원문 번역본: [FindAlphaWeibTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/FindAlphaWeibTAFC.md)

지정한 기울기 `beta`를 가진 2AFC(TAFC) Weibull 함수가 `pCorrect` 정답률에서 원하는 `threshold` 값을 갖도록 척도 매개변수 `alpha`를 역산합니다. 주로 시뮬레이션이나 테스트용 매개변수 설정에 활용합니다.

## 자주 쓰는 예시

```matlab
% 기울기 3.5에서 82% 정답 역치가 0.25가 되도록 alpha 계산
alpha = FindAlphaWeibTAFC(0.82, 0.25, 3.5);
% 검산: threshold 위치에서 정답률 확인 (0.82)
pCheck = ComputeWeibTAFC(0.25, alpha, 3.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pCorrect` | 목표 정답 확률 (`0.5 < pCorrect < 1.0` 권장) | 생략 불가 |
| `threshold` | 목표 역치 자극 강도 | 생략 불가 |
| `beta` | 고정된 Weibull 기울기 매개변수 | 생략 불가 |

반환값 `alpha`는 `threshold ./ (-log(2 * (1 - pCorrect))).^(1 ./ beta)`로 구한 Weibull 척도 매개변수입니다.

## 주의할 점

- `pCorrect <= 0` 또는 `pCorrect > 1`이면 오류가 발생합니다. TAFC 모델은 하한이 `0.5`이므로 실제로는 `0.5 < pCorrect < 1` 범위의 값을 전달해야 유효한 실수 `alpha`가 나옵니다.
- `FindThreshWeibTAFC`와 입력 인자 순서가 비슷하지만 두 번째 인자가 `alpha`가 아니라 목표 `threshold`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FindAlphaWeibTAFC](https://psychtoolbox.org/docs/FindAlphaWeibTAFC) · 확인: 2026-12-26 · 관련: [FindThreshWeibTAFC](FindThreshWeibTAFC.md), [ComputeWeibTAFC](ComputeWeibTAFC.md), [FitWeibTAFC](FitWeibTAFC.md)</sub>
