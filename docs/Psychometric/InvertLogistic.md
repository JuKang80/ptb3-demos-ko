# InvertLogistic — 로지스틱 함수의 역함수(자극 수준) 계산

> 📘 원문 번역본: [InvertLogistic — 원문 충실 번역](../../docs-full-ko/Psychometric/InvertLogistic.md)

밑이 10인 로지스틱 함수 `y = 1 / (1 + 10^-(a*x + b))`의 역함수를 계산해 목표 확률 `y`에 대응하는 자극 수준 `x`를 구합니다.

## 자주 쓰는 예시

```matlab
% 적합된 로지스틱 매개변수(a, b)에서 50% 및 75% 역치 계산
thresh50 = InvertLogistic(0.50, a, b);
thresh75 = InvertLogistic(0.75, a, b);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `y` | 목표 확률 값 (`0`~`1` 범위 스칼라) | 생략 불가 |
| `a` | 로지스틱 곡선의 기울기 매개변수 (`0`이 아닌 값) | 생략 불가 |
| `b` | 로지스틱 곡선의 절편 매개변수 | 생략 불가 |

반환값 `x`는 `(-log10((1 - y) / y) - b) / a`로 계산한 자극 수준입니다.

## 주의할 점

- `y == 1`은 `0.99`, `y == 0`은 `0.01`로 자동 보정해 로그 발산을 막습니다.
- 내부에서 행렬 나눗셈 `(1 - y) / y`와 스칼라 조건문 `if (y == 1)`을 사용하므로 `y`는 벡터가 아니라 **스칼라**로 전달해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/InvertLogistic](https://psychtoolbox.org/docs/InvertLogistic) · 확인: 2026-12-26 · 관련: [ComputeLogistic](ComputeLogistic.md), [FitLogistic](FitLogistic.md), [FitLogitYN](FitLogitYN.md)</sub>
