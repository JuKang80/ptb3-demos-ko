# Shuffle — 벡터·행렬·고차원 배열 무작위 섞기

> 📘 원문 번역본: [Shuffle — 원문 충실 번역](../../docs-full-ko/PsychProbability/Shuffle.md)

입력 벡터, 행렬, 고차원 배열 `X`의 원소 순서를 무작위로 섞어 재배열 결과 `Y`와 순열 인덱스 `index`를 반환합니다. 선택 인자 `bindDim`을 지정하면 해당 차원들을 하나로 묶어 같은 순서로 섞습니다.

## 자주 쓰는 예시

```matlab
[trialOrder, permIdx] = Shuffle(1:20);
shuffledRows = Shuffle(trialMatrix, 2);
[shuffledLayers, layerIdx] = Shuffle(volume3D, [2, 3]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `X` | 원소 순서를 섞을 벡터, 행렬 또는 고차원 배열 | 필수 |
| `bindDim` | 동일한 무작위 순서로 함께 묶어 이동할 차원 번호(또는 차원 벡터) | 각 열을 독립적으로 셔플 |

## 주의할 점

- `bindDim`을 생략하고 2차원 행렬을 넣으면 **각 열을 서로 독립적으로** 섞으므로, 시행 표의 행 단위를 유지한 채 섞으려면 `Shuffle(trialMatrix, 2)`를 사용합니다.
- 특정 차원 하나만 지정해 섞을 때는 `Shuffle(X, [1, 3])` 대신 `RandDim(X, 2)`처럼 `RandDim`을 쓰는 편이 간결합니다.

---
<sub>출처: [psychtoolbox.org/docs/Shuffle](https://psychtoolbox.org/docs/Shuffle) · 확인: 2026-12-26 · 관련: [RandDim](RandDim.md), [Sample](Sample.md), [Randi](Randi.md), [RandSample](RandSample.md)</sub>
