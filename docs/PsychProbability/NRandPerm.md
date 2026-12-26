# NRandPerm

- **원문 URL**: https://psychtoolbox.org/docs/NRandPerm
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `1..n` 무작위 순열에서 중복 없이 `nret`개 추출, 공식 예제, `rand` 상태 변경 주의사항, `See also`, 공식 소스 경로). 단, `nret > n`·`nret = 0`·비정수 입력 시의 오류 처리 및 반환 벡터 방향 규약은 원문 미기재(`미확인`).

## 개요

`NRandPerm`은 `1`부터 `n`까지의 정수 무작위 순열에서 **중복 없이 `nret`개의 정수를 무작위로 선택**해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/NRandPerm.m`)

```matlab
p = NRandPerm(n, nret)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `n` | 선택 대상 정수의 최댓값(`1`부터 `n`까지) |
| 입력 | `nret` | 중복 없이 반환할 원소의 개수 |
| 출력 | 반환 벡터 | `1..n` 중 중복 없이 무작위 추출된 `nret`개 정수 |

## 사용 예제

```matlab
% 1~6 중 중복 없이 4개 정수 추출 (예: [2 4 5 6])
p = NRandPerm(6, 4);
```

## 주의사항

- `NRandPerm`은 내부적으로 MATLAB/Octave의 `rand`를 호출하므로 **`rand`의 난수 생성기 상태(state)를 변경**합니다.

## 원문 미확인 사항

- `nret > n`, `nret <= 0`, `n <= 0` 또는 비정수 입력 시의 오류 처리 동작: `미확인`
- 반환값의 방향(항상 행 벡터 `1 x nret`인지 여부) 및 `nret` 생략 가능 여부: `미확인`

## 관련 함수

- `permute`, `randperm`
