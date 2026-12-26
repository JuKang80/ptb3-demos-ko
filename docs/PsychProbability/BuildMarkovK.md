# BuildMarkovK

- **원문 URL**: https://psychtoolbox.org/docs/BuildMarkovK
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (2가지 호출 문법, 마르코프 과정 공분산 행렬 생성 역할, 참고 문헌, 인자별 차이, 작성·수정 이력, 공식 소스 경로). 단, 구체적인 공분산 행렬 원소 공식과 상관 계수 `r`의 허용 범위 및 `var`가 행 벡터일 때의 처리는 원문 미기재(`미확인`).

## 개요

`BuildMarkovK`는 Pratt(pp. 131 ff.)에 정의된 **마르코프 과정(Markov process)의 공분산 행렬(covariance matrix)** `K`를 생성하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/BuildMarkovK.m`)

```matlab
K = BuildMarkovK(n, r, var)
K = BuildMarkovK(r, var)
```

## 호출 형식 및 인자

이 함수는 두 가지 호출 형식을 지원합니다.

| 호출 형식 | 인자 구성 | 설명 |
|---|---|---|
| 3인자 호출 | `BuildMarkovK(n, r, var)` | 모든 확률변수가 동일한 분산을 가진다고 가정. `var`는 스칼라 분산값이며 `n`에 따라 공분산 행렬 크기를 결정 |
| 2인자 호출 | `BuildMarkovK(r, var)` | 개별 확률변수의 분산이 서로 다를 수 있는 경우. `var`는 각 확률변수의 분산을 담은 **열 벡터(column vector)**로 전달 |

- **[역주]** 원문 문장 `"the random variables are assumed to have the save variance"`에서 `"save"`는 `"same"`의 오타로 보입니다.

## 참고 문헌 및 변경 이력

- 참고 문헌: Pratt, pp. 131 ff. (원문에 저서 제목·출판 연도는 생략됨)
- 변경 이력: `8/19/94` 최초 작성(`dhb`), `2/6/96` 두 번째 호출 형식 추가(`dhb`), `7/24/04` 서식 정리(`awi`)

## 원문 미확인 사항

- 인자 `r`의 정확한 수학적 정의(예: 인접 상관계수 `r^|i-j|` 여부) 및 허용 값 범위(`|r| <= 1` 등): `미확인`
- 2인자 형식에서 `var`로 행 벡터를 전달하거나 `var`에 음수 값이 포함되었을 때의 처리: `미확인`
- 참고 문헌 Pratt의 전체 서지 정보(예: William K. Pratt, *Digital Image Processing* 여부): `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
