# ComputeWeibTAFC — 2AFC(TAFC) Weibull 심리측정 함수 값 계산

> 📘 원문 번역본: [ComputeWeibTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/ComputeWeibTAFC.md)

2지선다(TAFC) 과제용 Weibull 함수 `pCorrect = 1.0 - 0.5 * exp(-(x ./ alpha).^beta)`의 정답 확률을 계산합니다.

## 자주 쓰는 예시

```matlab
% 단일 매개변수로 자극 강도별 정답률 계산
x = linspace(0.01, 1, 50)';
pCorrect = ComputeWeibTAFC(x, 0.3, 3.5);
% 열마다 다른 매개변수를 행 벡터로 적용
pMat = ComputeWeibTAFC([x, x], [0.2, 0.4], [3.0, 3.5]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 입력 자극 강도(스칼라, 벡터 또는 행렬) | 생략 불가 |
| `alpha` | Weibull 역치 척도 매개변수(스칼라 또는 `x`의 열 수와 같은 길이의 행 벡터) | 생략 불가 |
| `beta` | Weibull 기울기 매개변수(스칼라 또는 `x`의 열 수와 같은 길이의 행 벡터) | 생략 불가 |

반환값 `pCorrect`는 `x`와 같은 크기의 `0.5`~`1.0` 범위 정답 확률 배열입니다.

## 주의할 점

- `alpha`와 `beta`는 반드시 스칼라 또는 **행 벡터(`1 × N`)**여야 합니다. 열 벡터를 전달하거나 벡터 길이가 `x`의 열 개수와 다르면 오류가 발생합니다.
- 내부에서 `1e-15`보다 작은 `alpha`·`beta` 값은 자동으로 `1e-15`로 보정합니다.

---
<sub>출처: [psychtoolbox.org/docs/ComputeWeibTAFC](https://psychtoolbox.org/docs/ComputeWeibTAFC) · 확인: 2026-12-26 · 관련: [FindThreshWeibTAFC](FindThreshWeibTAFC.md), [FindAlphaWeibTAFC](FindAlphaWeibTAFC.md), [FitWeibTAFC](FitWeibTAFC.md), [ComputeWeibYN](ComputeWeibYN.md)</sub>
