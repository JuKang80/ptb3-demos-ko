# MultiNormalPDF — 다변량 정규분포 확률밀도(PDF) 계산

> 📘 원문 번역본: [MultiNormalPDF — 원문 충실 번역](../../docs-full-ko/PsychProbability/MultiNormalPDF.md)

평균 벡터 `u`와 공분산 행렬 `K`를 갖는 다변량 정규분포 `N(u, K)`에서 위치 벡터 `x`의 확률밀도 `p(x)`를 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
x = [0.5; -0.5];
meanVec = [0; 0];
covMatrix = [1.0 0.3; 0.3 1.0];
prob = MultiNormalPDF(x, meanVec, covMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 확률밀도를 평가할 위치 벡터 (열 벡터) | 필수 |
| `u` | 다변량 정규분포의 평균 벡터 (열 벡터) | 필수 |
| `K` | 다변량 정규분포의 공분산 행렬 | 필수 |

## 주의할 점

- `x`와 `u`는 반드시 **열 벡터**로 전달해야 합니다.
- 입력 인자 간 차원 일치 여부를 검사하지 않으므로, 호출 전에 `x`·`u`·`K`의 크기를 정확히 맞춰야 합니다.
- 공분산 행렬 `K`가 특이 행렬(역행렬이 존재하지 않음)이면 올바르게 동작하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiNormalPDF](https://psychtoolbox.org/docs/MultiNormalPDF) · 확인: 2026-12-26 · 관련: [MultiNormalDraw](MultiNormalDraw.md), [NormalPDF](NormalPDF.md)</sub>
