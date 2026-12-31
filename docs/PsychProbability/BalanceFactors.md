# BalanceFactors — 조건 조합당 반복 횟수 기준으로 요인 균형 배정

> 📘 원문 번역본: [BalanceFactors — 원문 충실 번역](../../docs-full-ko/PsychProbability/BalanceFactors.md)

주어진 요인 수준들의 모든 조합을 조건(cell)당 `N`회씩 균형 있게 배정하고, 선택적으로 시행 순서를 무작위 셔플해 반환합니다. 각 출력은 대응 입력 수준과 같은 자료형(수치 벡터 또는 셀 배열)으로 반환됩니다.

## 자주 쓰는 예시

```matlab
[targetPresent, setSize] = BalanceFactors(2, 0, 0:1, [3, 6, 9, 12]);
[conditionLabel, maskType] = BalanceFactors(3, 1, {'same', 'diff'}, {'none', 'pattern', 'meta'});
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `N` | 각 요인 수준 조합(cell)당 반복 횟수 | 필수 |
| `RND` | 시행 순서 무작위 셔플 여부 (`0`: 순서 유지, `0` 이외의 값: 셔플) | 필수 |
| `LVL1, LVL2, ...` | 각 요인의 수준 목록 (수치 벡터 또는 범주명 셀 배열, 1개 이상) | 필수 |

## 주의할 점

- 최소 3개 이상의 입력 인자(`N`, `RND`, 1개 이상의 요인 수준)를 전달해야 합니다.
- 총 시행 수는 `N × (각 요인 수준 수의 곱)`으로 결정되며, 반복 횟수 대신 목표 총 시행 수를 직접 지정하려면 `BalanceTrials`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/BalanceFactors](https://psychtoolbox.org/docs/BalanceFactors) · 확인: 2026-12-26 · 관련: [BalanceTrials](BalanceTrials.md), [Shuffle](Shuffle.md)</sub>
