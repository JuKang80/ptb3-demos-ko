# RandDim — 배열의 지정 차원만 무작위로 섞기

> 📘 원문 번역본: [RandDim — 원문 충실 번역](../../docs-full-ko/PsychProbability/RandDim.md)

2차원 행렬이나 고차원 배열 `in`에서 지정한 차원 `dim` 축을 따라 원소 순서를 무작위로 섞습니다.

## 자주 쓰는 예시

```matlab
trialTable = CombVec([1 2], [120 180]);
shuffledTrials = RandDim(trialTable, 2);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `in` | 무작위로 섞을 입력 행렬 또는 다차원 배열 | 필수 |
| `dim` | 순서를 섞을 대상 차원 번호 (`1`: 행, `2`: 열 등) | 필수 |

## 주의할 점

- `CombVec`으로 요인설계 시행표를 만든 뒤 `RandDim(trialTable, 2)`로 열(시행) 순서를 섞는 패턴으로 자주 활용합니다.
- `dim` 크기가 `1`이거나 `ndims(in)`보다 크면 입력 배열을 변경 없이 그대로 반환합니다.
- 섞인 인덱스까지 함께 얻거나 특정 차원을 묶어 셔플하려면 `Shuffle`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RandDim](https://psychtoolbox.org/docs/RandDim) · 확인: 2026-12-26 · 관련: [Shuffle](Shuffle.md), [CombVec](CombVec.md)</sub>
