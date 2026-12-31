# MultiNormalDraw — 다변량 정규분포 표본 추출

> 📘 원문 번역본: [MultiNormalDraw — 원문 충실 번역](../../docs-full-ko/PsychProbability/MultiNormalDraw.md)

평균 벡터 `u`와 공분산 행렬 `K`를 갖는 다변량 정규분포에서 표본 `n`개를 추출합니다. 반환 행렬의 각 열이 하나의 표본 벡터에 해당합니다.

## 자주 쓰는 예시

```matlab
meanVec = [0; 0];
covMatrix = [1.0 0.5; 0.5 1.0];
samples = MultiNormalDraw(100, meanVec, covMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 추출할 다변량 정규 표본 개수 | 필수 |
| `u` | 분포의 평균 벡터 | 필수 |
| `K` | 분포의 공분산 행렬 (`K = 0`은 특수 케이스로 처리) | 필수 |

## 주의할 점

- 반환 행렬은 총 `n`개의 열을 가지며, 각 열이 개별 표본 하나를 나타냅니다.
- 내부적으로 표준 다변량 정규분포 `N(0, I)` 표본을 생성한 뒤 공분산 `K`에 맞춰 선형 변환하며, `K = 0`인 경우도 별도로 처리합니다.
- 표본 추출이 아니라 확률밀도를 평가하려면 `MultiNormalPDF`를, 단변량 정규분포 표본은 `NormalDraw`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiNormalDraw](https://psychtoolbox.org/docs/MultiNormalDraw) · 확인: 2026-12-26 · 관련: [MultiNormalPDF](MultiNormalPDF.md), [NormalDraw](NormalDraw.md), [BuildMarkovK](BuildMarkovK.md)</sub>
