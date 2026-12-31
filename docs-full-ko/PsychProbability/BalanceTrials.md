# BalanceTrials — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BalanceTrials
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BalanceTrials — 목표 총 시행 수 기준으로 요인 균형 배정](../../docs/PsychProbability/BalanceTrials.md)

---

##### > Psychtoolbox > PsychProbability

`BalanceTrials`는 주어진 요인 수준(factor levels)에 따라 일련의 요인들을 균형 있게 배정합니다. 첫 번째 인자가 원하는 총 시행(trials) 수라는 점을 제외하면 `BalanceFactors`와 동일합니다. 이 함수는 각 시행에 대해 균형이 맞춰지고 선택적으로 무작위화된 요인 값을 담은 하나 이상의 벡터를 출력합니다.

```matlab
[F1, F2, ...] = BalanceTrials(NTRIALS, RND, LVL1, LVL2, ...)
```

`BalanceTrials`는 세 개 이상의 입력 인자와 함께 호출해야 합니다. 첫 번째 인자 `NTRIALS`는 원하는 총 시행 수를 지정합니다. 두 번째 인자 `RAND`(`RND`)는 반환되는 요인들을 섞을지(shuffle) 여부를 결정합니다(0이 아닌 값을 전달하면 섞습니다).

나머지 입력 인자들은 각 요인의 수준(levels)을 지정합니다. 요인 수준은 수치 벡터 또는 셀 배열(예: 범주 이름)로 지정할 수 있습니다. 반환되는 요인 목록은 대응하는 입력 수준과 동일한 클래스(자료형)를 갖습니다.

**경고 (WARNING):** `NTRIALS`가 각 요인의 수준 개수들을 모두 곱한 값의 배수가 아닌 경우, 실제로 생성되는 시행 수는 `NTRIALS`보다 많아집니다. 이러한 상황을 감지하려면 `numel(F1) == NTRIALS`인지 확인합니다.

### 예시 (EXAMPLES)

```matlab
[targetPresent, setSize] = BalanceTrials(80, 0, 0:1, [3 6 9 12]);

[target, setSize, dur] = ...
    BalanceTrials(72, 1, [0 1], [4 8 12], [0 100 200]);

[samediff, mask] = ...
    BalanceTrials(20, 1, {'same', 'diff'}, {'pattern', 'meta'});
```

---

### 관련 항목 (See also)

`BalanceFactors`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/BalanceTrials.m`
