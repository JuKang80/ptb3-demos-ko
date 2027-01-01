# ComputeWeibYN — Yes-No Weibull 심리측정 함수 값 계산

> 📘 원문 번역본: [ComputeWeibYN — 원문 충실 번역](../../docs-full-ko/Psychometric/ComputeWeibYN.md)

Yes-No 과제용 Weibull 함수 `pyes = 1.0 - exp(-(x ./ alpha).^beta)`의 "예(Yes)" 반응 확률을 계산합니다.

## 자주 쓰는 예시

```matlab
% 단일 매개변수로 자극 강도별 Yes 반응 확률 계산
x = linspace(0.01, 1, 50)';
pyes = ComputeWeibYN(x, 0.3, 3.0);
% 열마다 다른 매개변수를 행 벡터로 적용
pyesMat = ComputeWeibYN([x, x], [0.2, 0.4], [2.5, 3.5]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 입력 자극 강도(스칼라, 벡터 또는 행렬) | 생략 불가 |
| `alpha` | Weibull 척도 매개변수(스칼라 또는 `x`의 열 수와 같은 길이의 행 벡터) | 생략 불가 |
| `beta` | Weibull 기울기 매개변수(스칼라 또는 `x`의 열 수와 같은 길이의 행 벡터) | 생략 불가 |

반환값 `pyes`는 `x`와 같은 크기의 `0.0`~`1.0` 범위 Yes 반응 확률 배열입니다.

## 주의할 점

- `alpha`와 `beta`는 스칼라 또는 `x`의 열 개수와 길이가 같은 **행 벡터(`1 × N`)**로 전달해야 합니다. 열 벡터를 넣으면 오류가 발생합니다.
- `ComputeWeibTAFC`와 달리 우연 수준(0.5)이 없는 `0`~`1` 함수이며, `alpha`·`beta`의 하한(`1e-15`) 자동 보정을 수행하지 않으므로 `alpha <= 0` 입력에 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/ComputeWeibYN](https://psychtoolbox.org/docs/ComputeWeibYN) · 확인: 2026-12-26 · 관련: [FindThreshWeibYN](FindThreshWeibYN.md), [FitWeibYN](FitWeibYN.md), [ComputeWeibTAFC](ComputeWeibTAFC.md)</sub>
