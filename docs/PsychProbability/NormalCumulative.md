# NormalCumulative — 단변량 정규 누적분포함수(CDF) 계산

> 📘 원문 번역본: [NormalCumulative — 원문 충실 번역](../../docs-full-ko/PsychProbability/NormalCumulative.md)

평균 `u`와 분산 `var`를 갖는 단변량 정규분포 `N(u, var)`에서 표본이 `x`보다 작을 누적 확률을 계산합니다.

## 자주 쓰는 예시

```matlab
prob = NormalCumulative(1.96, 0, 1);
cdfValues = NormalCumulative([-1, 0, 1], 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 누적 확률을 평가할 기준값 (스칼라 또는 배열) | 필수 |
| `u` | 정규분포의 평균 | 필수 |
| `var` | 정규분포의 분산 (표준편차가 아님) | 필수 |

## 주의할 점

- 세 번째 인자 `var`는 표준편차(SD)가 아니라 **분산(variance)**이므로 표준편차 `sigma`를 사용할 때는 `sigma^2`을 전달합니다.
- 특정 구간의 확률은 `NormalProb`, 확률밀도(PDF)는 `NormalPDF`, 난수 표본 추출은 `NormalDraw`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NormalCumulative](https://psychtoolbox.org/docs/NormalCumulative) · 확인: 2026-12-26 · 관련: [NormalProb](NormalProb.md), [NormalPDF](NormalPDF.md), [NormalDraw](NormalDraw.md)</sub>
