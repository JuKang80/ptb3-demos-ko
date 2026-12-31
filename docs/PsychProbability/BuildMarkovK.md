# BuildMarkovK — 마르코프 과정 공분산 행렬 생성

> 📘 원문 번역본: [BuildMarkovK — 원문 충실 번역](../../docs-full-ko/PsychProbability/BuildMarkovK.md)

마르코프 과정(Markov process)의 공분산 행렬 `K`를 생성합니다. 모든 변수의 분산이 같을 때는 행렬 크기 `n`과 스칼라 분산을 전달하고, 분산이 다를 때는 분산 열 벡터만 전달해 2인자로 호출합니다.

## 자주 쓰는 예시

```matlab
covMatrix = BuildMarkovK(4, 0.8, 1.0);
covMatrix = BuildMarkovK(0.8, [1.0; 2.0; 1.5; 1.0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 생성할 공분산 행렬 크기 (모든 변수의 분산이 같을 때 지정) | `var`를 분산 열 벡터로 받는 2인자 형식으로 처리 |
| `r` | 마르코프 과정의 상관 계수 | 필수 |
| `var` | 스칼라 분산값(3인자 호출) 또는 각 변수의 분산 열 벡터(2인자 호출) | 필수 |

## 주의할 점

- 3인자 형식 `BuildMarkovK(n, r, var)`은 모든 확률변수가 동일한 분산을 가진다고 가정하며 `var`에 스칼라 값을 넣습니다.
- 2인자 형식 `BuildMarkovK(r, var)`은 개별 변수의 분산이 다를 때 사용하며 `var`는 열 벡터로 전달합니다.
- 생성한 공분산 행렬을 상관 행렬로 변환하려면 `CovToCorr`를 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/BuildMarkovK](https://psychtoolbox.org/docs/BuildMarkovK) · 확인: 2026-12-26 · 관련: [CovToCorr](CovToCorr.md), [MultiNormalDraw](MultiNormalDraw.md)</sub>
