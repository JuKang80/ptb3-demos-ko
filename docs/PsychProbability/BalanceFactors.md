# BalanceFactors

- **원문 URL**: https://psychtoolbox.org/docs/BalanceFactors
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 요인 수준 조합 균형 배정 및 무작위화 동작, `BalanceTrials`와의 차이, 입력·출력 형식, 공식 예제, `See also`, 공식 소스 경로). 단, 반환 벡터의 행/열 방향, 수준 벡터에 중복 값이나 빈 배열이 포함된 경우의 처리 및 내부 난수 생성 방식은 원문 미기재(`미확인`).

## 개요

`BalanceFactors`는 주어진 요인(factor) 수준들을 모든 조합에 대해 균형 있게 배정하고, 선택적으로 시행 순서를 무작위로 섞어 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/BalanceFactors.m`)

```matlab
[F1, F2, ...] = BalanceFactors(N, RND, LVL1, LVL2, ...)
```

- `BalanceTrials`와 기본적으로 동일하지만, 첫 번째 인자 `N`이 전체 시행 수가 아니라 **각 조건 조합(cell)당 반복 횟수(replicates per cell)**를 지정한다는 점이 다릅니다.
- 출력으로 하나 이상의 벡터 또는 셀 배열(cell array)을 반환하며, 각 출력은 균형 잡힌(그리고 옵션에 따라 무작위화된) 시행별 요인 값을 담습니다.
- 참고: 공식 `PsychProbability` 색인 페이지(`https://psychtoolbox.org/docs/PsychProbability`)에는 `BalanceFactors.m`이 David E. Fencsik에 의해 기여되었음이 기록되어 있습니다.

## 입력 인자 및 반환값

`BalanceFactors`는 **최소 3개 이상의 입력 인자**로 호출해야 합니다.

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `N` | 필수 | 각 요인 수준 조합(cell)당 반복 횟수(replicates) |
| 입력 | `RND` | 필수 | 반환된 요인 목록의 무작위 셔플 여부. `0`이 아닌 값을 전달하면 시행 순서를 무작위로 섞음 |
| 입력 | `LVL1, LVL2, ...` | 필수 (1개 이상) | 각 요인의 수준(levels) 목록. 수치 벡터 또는 문자열 범주명 등을 담은 셀 배열로 지정 가능 |
| 출력 | `F1, F2, ...` | - | 각 요인에 대응하는 시행별 값 목록. 대응 입력 수준(`LVL1`, `LVL2`, ...)과 동일한 자료형(class)으로 반환 |

## 사용 예제

```matlab
% 2 x 4 조합을 셀당 2회 반복, 셔플 없음
[targetPresent, setSize] = BalanceFactors(2, 0, 0:1, [3 6 9 12]);

% 2 x 3 x 3 조합을 셀당 1회 반복, 무작위 셔플
[target, setSize, dur] = ...
    BalanceFactors(1, 1, [0 1], [4 8 12], [0 100 200]);

% 셀 배열(범주명)을 이용한 2 x 3 조합, 셀당 3회 반복 및 셔플
[samediff, mask] = ...
    BalanceFactors(3, 1, {'same', 'diff'}, {'none', 'pattern', 'meta'});
```

## 원문 미확인 사항

- 반환되는 `F1, F2, ...`의 방향(열 벡터 vs 행 벡터) 및 출력 인자 개수가 요인 수와 다를 때의 동작: `미확인`
- `N`이 0 이하이거나 정수가 아닐 때, 또는 `LVL`에 중복 원소·빈 배열이 들어올 때의 오류 처리: `미확인`
- 내부적으로 `Shuffle`·`rand` 등 어떤 난수 함수로 셔플을 수행하는지 여부: `미확인`

## 관련 함수

- `BalanceTrials`
