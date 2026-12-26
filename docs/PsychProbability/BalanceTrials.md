# BalanceTrials

- **원문 URL**: https://psychtoolbox.org/docs/BalanceTrials
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 목표 시행 수 기반 요인 균형 배정 및 무작위화, `BalanceFactors`와의 차이, `NTRIALS`가 조합 수의 배수가 아닐 때의 경고 및 확인 방법, 공식 예제, `See also`, 공식 소스 경로). 단, 반환 벡터의 행/열 방향과 `NTRIALS`가 0 이하일 때의 처리는 원문 미기재(`미확인`).

## 개요

`BalanceTrials`는 주어진 요인(factor) 수준들을 모든 조합에 대해 균형 있게 배정하고, 선택적으로 시행 순서를 무작위로 섞어 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/BalanceTrials.m`)

```matlab
[F1, F2, ...] = BalanceTrials(NTRIALS, RND, LVL1, LVL2, ...)
```

- `BalanceFactors`와 기본적으로 동일하지만, 첫 번째 인자로 셀당 반복 횟수가 아닌 **원하는 총 시행 수(`NTRIALS`)**를 지정한다는 점이 다릅니다.
- 각 출력은 시행별 요인 값을 담은 벡터(또는 셀 배열)로 반환됩니다.

## 입력 인자 및 반환값

`BalanceTrials`는 **최소 3개 이상의 입력 인자**로 호출해야 합니다.

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `NTRIALS` | 필수 | 생성하고자 하는 목표 시행 수 |
| 입력 | `RND` | 필수 | 반환된 요인 목록의 무작위 셔플 여부. `0`이 아닌 값을 전달하면 시행 순서를 무작위로 섞음 |
| 입력 | `LVL1, LVL2, ...` | 필수 (1개 이상) | 각 요인의 수준(levels) 목록. 수치 벡터 또는 범주명을 담은 셀 배열로 지정 가능 |
| 출력 | `F1, F2, ...` | - | 각 요인에 대응하는 시행별 값 목록. 대응 입력 수준과 동일한 자료형(class)으로 반환 |

- **[역주]** 원문 시그니처는 두 번째 인자를 `RND`로 표기하지만, 본문 설명에서는 `"The second argument, RAND, determines..."`처럼 `RAND`로 혼용 표기했습니다.

## 주의사항 (`NTRIALS` 배수 불일치)

- **경고**: `NTRIALS`가 모든 요인 수준 개수의 곱(전체 조건 조합 수)으로 정확히 나누어떨어지지 않으면, 균형을 유지하기 위해 실제 생성되는 시행 수가 `NTRIALS`보다 **많아집니다**.
- 이러한 상황이 발생했는지 코드에서 확인하려면 `numel(F1) == NTRIALS` 여부를 검사해야 합니다.

## 사용 예제

```matlab
% 총 80시행 (2 x 4 = 8 조합의 배수), 셔플 없음
[targetPresent, setSize] = BalanceTrials(80, 0, 0:1, [3 6 9 12]);

% 총 72시행 (2 x 3 x 3 = 18 조합의 배수), 무작위 셔플
[target, setSize, dur] = ...
    BalanceTrials(72, 1, [0 1], [4 8 12], [0 100 200]);

% 셀 배열을 이용한 2 x 2 조합, 20시행, 무작위 셔플
[samediff, mask] = ...
    BalanceTrials(20, 1, {'same', 'diff'}, {'pattern', 'meta'});
```

## 원문 미확인 사항

- 반환되는 `F1, F2, ...`의 행/열 방향 및 `NTRIALS`가 배수가 아닐 때 정확히 올림 배수(`ceil`)로 맞춰지는지 여부: `미확인`
- `NTRIALS`가 0 이하이거나 비정수일 때의 오류 처리 동작: `미확인`
- 내부 무작위화 알고리즘 세부 구현: `미확인`

## 관련 함수

- `BalanceFactors`
