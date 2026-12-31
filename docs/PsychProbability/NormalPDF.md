# NormalPDF — 단변량 정규 확률밀도함수(PDF) 계산

> 📘 원문 번역본: [NormalPDF — 원문 충실 번역](../../docs-full-ko/PsychProbability/NormalPDF.md)

평균 `u`와 분산 `theVar`를 갖는 단변량 정규분포의 확률밀도함수 값 `p(x)`를 `x`의 각 원소에 대해 계산합니다.

## 자주 쓰는 예시

```matlab
density = NormalPDF(0, 0, 1);
densities = NormalPDF(-2:0.5:2, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 확률밀도를 평가할 값 (스칼라 또는 배열) | 필수 |
| `u` | 정규분포의 평균 | 필수 |
| `theVar` | 정규분포의 분산 (표준편차가 아님) | 필수 |

## 주의할 점

- 세 번째 인자 `theVar`는 표준편차가 아니라 **분산(variance)**입니다.
- 반환값은 구간 확률이 아니라 연속분포의 확률밀도(PDF)이므로 분산이 작을 때는 `1`보다 큰 값이 나올 수 있습니다.
- 누적 확률(CDF)은 `NormalCumulative`, 구간 확률은 `NormalProb`, 다변량 밀도는 `MultiNormalPDF`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NormalPDF](https://psychtoolbox.org/docs/NormalPDF) · 확인: 2026-12-26 · 관련: [NormalCumulative](NormalCumulative.md), [NormalProb](NormalProb.md), [MultiNormalPDF](MultiNormalPDF.md)</sub>
