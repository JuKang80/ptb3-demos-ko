# ChiSqrCumulative — 카이제곱 누적분포함수(CDF) 계산

> 📘 원문 번역본: [ChiSqrCumulative — 원문 충실 번역](../../docs-full-ko/PsychProbability/ChiSqrCumulative.md)

자유도 `v`인 카이제곱(chi-squared) 분포에서 통계량이 `X2` 이하일 누적 확률 `P(X2|v)`를 계산합니다. 단위 분산 정규분포 확률변수 `v`개의 제곱합이 `X2` 이하가 될 확률을 불완전 감마 함수로 구합니다.

## 자주 쓰는 예시

```matlab
prob = ChiSqrCumulative(5.99, 2);
probs = ChiSqrCumulative([3.84, 5.99, 7.81], [1, 2, 3]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `X2` | 누적 확률을 평가할 카이제곱 값 (스칼라 또는 행렬) | 필수 |
| `v` | 자유도 (스칼라 또는 `X2`와 같은 크기의 행렬) | 필수 |

## 주의할 점

- `X2`와 `v`는 크기가 같은 행렬이거나 둘 중 하나가 스칼라여야 합니다.
- 내부적으로 Press et al.(*Numerical Recipes*, 식 6.2.17)의 불완전 감마 함수를 사용하며, `ChiSqrCumulative(5.99, 2)`는 약 `0.9500`을 반환합니다.
- 누적 확률 대신 특정 지점의 확률밀도(PDF)가 필요하면 `ChiSquarePDF`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ChiSqrCumulative](https://psychtoolbox.org/docs/ChiSqrCumulative) · 확인: 2026-12-26 · 관련: [ChiSquarePDF](ChiSquarePDF.md), [NormalCumulative](NormalCumulative.md)</sub>
