# ChiSquarePDF — 카이제곱 확률밀도함수(PDF) 계산

> 📘 원문 번역본: [ChiSquarePDF — 원문 충실 번역](../../docs-full-ko/PsychProbability/ChiSquarePDF.md)

자유도 `df`를 갖는 카이제곱(chi-squared) 분포의 확률밀도함수(PDF) 값을 `x`에서 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
density = ChiSquarePDF(3.5, 4);
densities = ChiSquarePDF([1, 2, 4, 6], 3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 확률밀도를 평가할 값 (스칼라 또는 행렬) | 필수 |
| `df` | 자유도 (반드시 스칼라) | 필수 |

## 주의할 점

- `x`는 스칼라나 행렬 모두 전달할 수 있지만, 자유도 `df`는 반드시 스칼라여야 합니다.
- 확률밀도가 아니라 `X2` 이하일 누적 확률(CDF)을 계산하려면 `ChiSqrCumulative`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ChiSquarePDF](https://psychtoolbox.org/docs/ChiSquarePDF) · 확인: 2026-12-26 · 관련: [ChiSqrCumulative](ChiSqrCumulative.md), [NormalPDF](NormalPDF.md)</sub>
