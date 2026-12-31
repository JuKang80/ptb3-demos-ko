# CombVec — 입력 열 벡터들의 모든 조합 행렬 생성

> 📘 원문 번역본: [CombVec — 원문 충실 번역](../../docs-full-ko/PsychProbability/CombVec.md)

임의 개수의 입력 행렬에서 열 벡터를 하나씩 골라 세로로 이어 붙인 모든 가능한 조합(Cartesian product) 행렬을 생성합니다. 각 입력이 `N1`, `N2`, ...개의 열을 가지면 총 `N1 * N2 * ...`개의 열로 구성된 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
a1 = [1 2];
a2 = [3 4; 3 4];
combined = CombVec(a1, a2);
trials = RandDim(repmat(CombVec([1 2], [120 180]), 1, 2), 2);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `A1, A2, ...` | 각각 열 벡터들로 구성된 임의 개수의 입력 행렬 | 필수 |

## 주의할 점

- 조합은 행이 아니라 **열 벡터 단위**로 생성되며, 각 결과 열은 `A1`의 열 아래에 `A2` 등의 열을 순서대로 쌓아 구성합니다.
- 요인설계 시행표를 만들 때는 `CombVec`으로 조합을 만들고 `repmat`으로 반복한 뒤 `RandDim(..., 2)`로 열 순서를 무작위화하는 패턴을 자주 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CombVec](https://psychtoolbox.org/docs/CombVec) · 확인: 2026-12-26 · 관련: [RandDim](RandDim.md), [BalanceFactors](BalanceFactors.md), [BalanceTrials](BalanceTrials.md)</sub>
