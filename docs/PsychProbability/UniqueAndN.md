# UniqueAndN

- **원문 URL**: https://psychtoolbox.org/docs/UniqueAndN
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정렬된 고유 원소 및 각 출현 빈도 반환, 선택 인자 `operateByRow`를 통한 고유 행 단위 집계, 작성·수정 이력, 공식 소스 경로). 단, 반환 벡터의 방향, `NaN` 원소 취급 방식, 셀 배열/문자열 지원 여부 및 빈 배열 입력 시 결과는 원문 미기재(`미확인`).

## 개요

`UniqueAndN`은 입력 배열 `input`에서 **정렬된 고유 원소(unique elements)**와 각 원소가 배열에 **몇 번 등장했는지(출현 횟수)**를 함께 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/UniqueAndN.m`)

```matlab
[uniques, n] = UniqueAndN(input, [operateByRow=false])
```

- 선택 인자 `operateByRow`를 `true`로 설정하면 개별 원소 대신 **고유 행(unique rows)**과 각 행의 출현 횟수를 집계해 반환합니다.
- **[역주]** 원문 문장 `"the number of times the item ocurred"`에 `"occurred"`의 오타(`"ocurred"`)가 있습니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 기본값 | 설명 |
|---|---|---|---|---|
| 입력 | `input` | 필수 | 없음 | 고유 원소 또는 고유 행과 빈도를 계산할 입력 배열 |
| 입력 | `operateByRow` | 선택 | `false` | `true`이면 고유 원소 대신 고유 행 단위로 집계 |
| 출력 | `uniques` | - | - | 정렬된 고유 원소 목록(또는 `operateByRow=true`일 때 고유 행 행렬) |
| 출력 | `n` | - | - | `uniques`의 각 항목이 `input`에 등장한 횟수 |

## 변경 이력

- `2008` 최초 작성(`DN`)
- `2017` 행 단위(`byRow`) 옵션 추가(`DN`)

## 원문 미확인 사항

- 반환값 `uniques` 및 `n`의 행/열 방향과 `NaN` 값이 여러 개 포함될 때 별개 항목으로 취급하는지 여부: `미확인`
- 셀 배열·문자열·구조체·3차원 이상 배열 및 빈 배열 입력 시의 동작: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
