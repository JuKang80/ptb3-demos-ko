# CovToCorr — 공분산 행렬을 상관 행렬로 변환

> 📘 원문 번역본: [CovToCorr — 원문 충실 번역](../../docs-full-ko/PsychProbability/CovToCorr.md)

공분산 행렬(covariance matrix) `K`로부터 상관 행렬(correlation matrix)을 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
covMatrix = BuildMarkovK(4, 0.8, 2.0);
corrMatrix = CovToCorr(covMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `K` | 상관 행렬로 변환할 공분산 행렬 | 필수 |

## 주의할 점

- 입력 `K`는 각 변수의 분산과 공분산을 담은 공분산 행렬이어야 합니다.
- 마르코프 과정의 공분산 행렬을 먼저 생성하려면 `BuildMarkovK`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CovToCorr](https://psychtoolbox.org/docs/CovToCorr) · 확인: 2026-12-26 · 관련: [BuildMarkovK](BuildMarkovK.md), [FindNeighborCorr](FindNeighborCorr.md)</sub>
