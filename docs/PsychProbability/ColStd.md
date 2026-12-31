# ColStd — 1행 행렬도 벡터로 유지하는 열별 표준편차

> 📘 원문 번역본: [ColStd — 원문 충실 번역](../../docs-full-ko/PsychProbability/ColStd.md)

입력 행렬 `matrix`의 각 열 표준편차를 계산해 벡터로 반환합니다. MATLAB 기본 `std`와 달리 행이 1개뿐인 행렬을 넣어도 스칼라로 축약하지 않고 열별 값을 담은 벡터로 돌려줍니다.

## 자주 쓰는 예시

```matlab
stdValues = ColStd([1 2 3; 4 5 6]);
singleRowStd = ColStd([10 20 30]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `matrix` | 열별 표준편차를 계산할 2차원 행렬 (1행 행렬 포함) | 필수 |

## 주의할 점

- 행 개수가 1개인 행렬에서도 스칼라로 축약되지 않으므로, 행 수가 동적으로 변하는 실험 데이터 요약 코드에서 일관된 벡터 형태를 유지합니다.
- 같은 방식으로 열별 평균을 구하려면 `ColMean`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ColStd](https://psychtoolbox.org/docs/ColStd) · 확인: 2026-12-26 · 관련: [ColMean](ColMean.md)</sub>
