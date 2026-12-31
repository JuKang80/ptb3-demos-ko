# Sample — 벡터 또는 행렬 각 열에서 무작위 원소 1개 추출

> 📘 원문 번역본: [Sample — 원문 충실 번역](../../docs-full-ko/PsychProbability/Sample.md)

입력 `X`가 벡터이면 전체에서 원소 1개를, `m x n` 행렬이면 각 열마다 원소 1개씩을 무작위로 뽑아 값 `Y`와 위치 인덱스 `index`를 반환합니다.

## 자주 쓰는 예시

```matlab
[pickedVal, pickedIdx] = Sample([10, 20, 30, 40]);
[colSamples, rowIdx] = Sample([1 10; 2 20; 3 30]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `X` | 표본을 추출할 벡터 또는 `m x n` 행렬 (`m > 1 && n > 1`) | 필수 |

## 주의할 점

- 벡터 입력 시 `Y = X(index)`를, 행렬 입력 시 각 열 `j`에 대해 `Y(j) = X(index(j), j)`를 만족합니다.
- 표본을 여러 개 뽑아 지정 크기 배열로 받으려면 `PsychRandSample`(`RandSample`)이나 `RandSel`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Sample](https://psychtoolbox.org/docs/Sample) · 확인: 2026-12-26 · 관련: [RandSample](RandSample.md), [Shuffle](Shuffle.md), [Randi](Randi.md)</sub>
