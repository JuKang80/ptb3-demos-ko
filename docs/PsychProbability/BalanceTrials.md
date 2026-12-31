# BalanceTrials — 목표 총 시행 수 기준으로 요인 균형 배정

> 📘 원문 번역본: [BalanceTrials — 원문 충실 번역](../../docs-full-ko/PsychProbability/BalanceTrials.md)

주어진 요인 수준들의 모든 조합을 목표 시행 수 `NTRIALS`에 맞춰 균형 있게 배정하고, 선택적으로 시행 순서를 무작위 셔플해 반환합니다. 첫 번째 인자로 조건당 반복 횟수가 아닌 총 시행 수를 받는 점만 `BalanceFactors`와 다릅니다.

## 자주 쓰는 예시

```matlab
[targetPresent, setSize] = BalanceTrials(80, 0, 0:1, [3, 6, 9, 12]);
[conditionLabel, maskType] = BalanceTrials(20, 1, {'same', 'diff'}, {'pattern', 'meta'});
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `NTRIALS` | 생성하려는 목표 총 시행 수 | 필수 |
| `RND` | 시행 순서 무작위 셔플 여부 (`0`: 순서 유지, `0` 이외의 값: 셔플) | 필수 |
| `LVL1, LVL2, ...` | 각 요인의 수준 목록 (수치 벡터 또는 범주명 셀 배열, 1개 이상) | 필수 |

## 주의할 점

- `NTRIALS`가 모든 요인 수준 수의 곱(전체 조합 수)으로 나누어떨어지지 않으면 균형을 유지하기 위해 실제 시행 수가 `NTRIALS`보다 **많아집니다**. 코드에서 `numel(targetPresent) == NTRIALS`로 초과 여부를 확인합니다.
- 최소 3개 이상의 입력 인자를 전달해야 하며, 각 출력은 대응 입력 수준과 같은 자료형(수치 벡터 또는 셀 배열)으로 반환됩니다.
- 총 시행 수 대신 조건 조합당 반복 횟수를 직접 지정하려면 `BalanceFactors`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/BalanceTrials](https://psychtoolbox.org/docs/BalanceTrials) · 확인: 2026-12-26 · 관련: [BalanceFactors](BalanceFactors.md), [Shuffle](Shuffle.md)</sub>
