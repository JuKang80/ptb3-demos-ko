# CovToCorr

- **원문 URL**: https://psychtoolbox.org/docs/CovToCorr
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 공분산 행렬에서 상관 행렬 계산 역할, 공식 소스 경로). 단, 대각 성분이 0이거나 비대칭·비양정치 행렬이 입력될 때의 처리는 원문 미기재(`미확인`).

## 개요

`CovToCorr`는 공분산 행렬(covariance matrix) `K`로부터 **상관 행렬(correlation matrix)** `corr`을 계산해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/CovToCorr.m`)

```matlab
corr = CovToCorr(K)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `K` | 공분산 행렬 |
| 출력 | `corr` | `K`로부터 계산된 상관 행렬 |

## 원문 미확인 사항

- 대각 성분(분산)이 `0`이거나 음수인 경우, 또는 정사각·대칭 행렬이 아닌 입력에 대한 오류·`NaN` 처리 방식: `미확인`
- 수치적 반올림으로 대각 성분이 정확히 `1`이 아닐 때의 보정 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
