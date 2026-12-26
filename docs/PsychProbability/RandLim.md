# RandLim

- **원문 URL**: https://psychtoolbox.org/docs/RandLim
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (하한 `LOWER`·상한 `UPPER` 균등분포 의사난수 행렬 생성, 크기 벡터 `N` 규칙 및 예시, 행렬 형태 경계 입력 지원, 공식 소스 경로). 단, 공식 웹 문서 본문에 호출 시그니처(인자 순서)와 `LOWER > UPPER`일 때의 처리 및 구간 개폐 여부(`(LOWER, UPPER)` vs `[LOWER, UPPER]`)는 미기재(`미확인`).

## 개요

`RandLim`은 하한 `LOWER`와 상한 `UPPER` 사이의 **균등분포(uniform distribution)**에서 의사난수(pseudo-random values)를 추출해 지정된 크기 `N`의 배열로 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/RandLim.m`)

- **[역주]** 공식 웹 문서(`https://psychtoolbox.org/docs/RandLim`) 본문에는 함수 호출 시그니처 줄(인자 순서)이 생략되어 있고 인자 `N`, `LOWER`, `UPPER`의 의미만 기술되어 있습니다. 따라서 공식 웹 문서 단독으로는 정확한 인자 순서를 단정할 수 없습니다(`미확인`, 실제 호출 문법은 MATLAB에서 `help RandLim` 또는 소스 파일 `RandLim.m`을 확인하세요).

## 인자 설명

| 이름 | 설명 |
|---|---|
| `N` | 출력 배열의 차원 크기를 지정하는 벡터 (`rand(N)`의 크기 규칙과 동일) |
| `LOWER` | 균등분포 하한. 임의의 실수 스칼라 또는 `rand(N)`과 동일한 크기의 행렬 가능 |
| `UPPER` | 균등분포 상한. 임의의 실수 스칼라 또는 `rand(N)`과 동일한 크기의 행렬 가능 |

### `N` 지정에 따른 출력 크기 규칙

| `N` 입력 | 생성되는 출력 크기 |
|---|---|
| `N = [3]` | `3 x 3` 행렬 |
| `N = [1, 3]` | `1 x 3` 행렬 |
| `N = [17, 1, 3]` | `17 x 1 x 3` 배열 |

## 원문 미확인 사항

- 공식 웹 문서 본문상 정확한 함수 호출 시그니처 및 인자 순서(`(N, LOWER, UPPER)` 여부 등): `미확인`
- 생성 난수가 열린구간 `(LOWER, UPPER)`인지 닫힌구간 `[LOWER, UPPER]`인지 여부 및 `LOWER > UPPER`일 때의 처리: `미확인`
- `LOWER` 또는 `UPPER` 행렬 크기가 `rand(N)`과 일치하지 않을 때의 오류 동작: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (본문에서 MATLAB `rand` 언급)
