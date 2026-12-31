# NormalProb — 정규분포 특정 구간의 확률 계산

> 📘 원문 번역본: [NormalProb — 원문 충실 번역](../../docs-full-ko/PsychProbability/NormalProb.md)

평균 `u`와 분산 `var`를 갖는 단변량 정규분포 `N(u, var)`의 값이 `[center - width/2, center + width/2]` 구간 안에 놓일 확률을 계산합니다.

## 자주 쓰는 예시

```matlab
prob = NormalProb(0, 2, 0, 1);
binProbs = NormalProb([-1, 0, 1], 0.5, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `center` | 확률을 구할 구간의 중심값 (스칼라 또는 배열) | 필수 |
| `width` | 구간의 전체 폭 (`center - width/2` ~ `center + width/2`) | 필수 |
| `u` | 정규분포의 평균 | 필수 |
| `var` | 정규분포의 분산 (표준편차가 아님) | 필수 |

## 주의할 점

- 네 번째 인자 `var`는 표준편차가 아니라 **분산(variance)**입니다.
- 내부적으로 `NormalCumulative`를 호출해 구간 양 끝점의 누적 확률 차이를 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/NormalProb](https://psychtoolbox.org/docs/NormalProb) · 확인: 2026-12-26 · 관련: [NormalCumulative](NormalCumulative.md), [NormalPDF](NormalPDF.md), [NormalDraw](NormalDraw.md)</sub>
