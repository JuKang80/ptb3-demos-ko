# FindNeighborCorr — 데이터셋의 최근접 이웃 상관 계산

> 📘 원문 번역본: [FindNeighborCorr — 원문 충실 번역](../../docs-full-ko/PsychProbability/FindNeighborCorr.md)

입력 데이터셋 `X`에서 최근접 이웃 상관(nearest neighbor correlation)을 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
dataMatrix = randn(10, 4);
neighborCorr = FindNeighborCorr(dataMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `X` | 최근접 이웃 상관을 계산할 데이터셋 | 필수 |

## 주의할 점

- 공분산 행렬에서 전체 변수 쌍의 상관 행렬을 계산하려면 `CovToCorr`를 사용합니다.
- 입력 행렬의 행·열 규약과 이웃 정의는 사용 전 `PsychProbability/FindNeighborCorr.m` 구현을 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/FindNeighborCorr](https://psychtoolbox.org/docs/FindNeighborCorr) · 확인: 2026-12-26 · 관련: [CovToCorr](CovToCorr.md), [BuildMarkovK](BuildMarkovK.md)</sub>
