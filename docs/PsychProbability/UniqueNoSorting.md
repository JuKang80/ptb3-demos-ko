# UniqueNoSorting

- **원문 URL**: https://psychtoolbox.org/docs/UniqueNoSorting
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정렬 없이 등장 순서 또는 마지막 등장 순서 기준으로 고유 원소 반환, `mode` 옵션 `'first'`/`'last'` 및 기본값, 작성 이력, 공식 소스 경로). 단, 2차원 행렬·셀 배열 입력 지원 여부, `NaN` 처리 및 출력 벡터의 행/열 방향 보존 여부는 원문 미기재(`미확인`).

## 개요

`UniqueNoSorting`은 MATLAB의 `unique`와 유사하게 벡터 `sequence`의 고유 원소를 추출하되, 값을 오름차순으로 정렬하지 않고 **최초 등장 순서** 또는 **최종 등장(소멸) 순서**를 유지해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/UniqueNoSorting.m`)

```matlab
output = UniqueNoSorting(sequence, mode)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 기본값 | 설명 |
|---|---|---|---|---|
| 입력 | `sequence` | 필수 | 없음 | 고유 원소를 추출할 입력 벡터 |
| 입력 | `mode` | 선택 | `'first'` | 비정렬 기준 지정: `'first'`(최초 등장 순서, *in order of appearance*) 또는 `'last'`(최종 등장 순서, *in order of disappearance*) |
| 출력 | `output` | - | - | 지정된 순서 규칙에 따라 정렬 없이 추출된 고유 원소 목록 |

## 변경 이력

- `2008-05-06` 최초 작성(`JvR`)

## 원문 미확인 사항

- `sequence`가 2차원 행렬·빈 벡터·셀 배열·`NaN` 포함 벡터일 때의 동작: `미확인`
- 입력이 열 벡터/행 벡터일 때 `output`이 입력 방향을 그대로 유지하는지 여부 및 잘못된 `mode` 문자열 전달 시 오류 처리: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (본문에서 MATLAB `unique` 언급)
