# ChiSquarePDF

- **원문 URL**: https://psychtoolbox.org/docs/ChiSquarePDF
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 카이제곱 확률밀도함수 계산 역할, 입력 크기 제약, 참고 문헌 및 변경 이력, 공식 소스 경로). 단, `x <= 0` 및 `df <= 0` 입력 시 반환값과 `df`가 행렬일 때의 오류 동작은 원문 미기재(`미확인`).

## 개요

`ChiSquarePDF`는 자유도 `df`를 갖는 **카이제곱(chi-squared) 분포의 확률밀도함수(PDF)** 값을 `x`에서 계산해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/ChiSquarePDF.m`)

```matlab
pdf = ChiSquarePDF(x, df)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `x` | PDF를 평가할 값. 스칼라 또는 행렬 가능 |
| 입력 | `df` | 자유도(degrees of freedom). **반드시 스칼라(scalar)**여야 함 |
| 출력 | `pdf` | 입력 `x`의 각 원소에 대한 카이제곱 확률밀도 값 |

## 참고 문헌 및 변경 이력

- 참고 문헌: Ronald J. Tallarida, *Pocket Book of Integrals and Mathematical Functions*, CRC Press, 1991, p. 103
- 저자 및 변경 이력: Denis G. Pelli(1993) 최초 작성, `5/19/96` 서식 수정(`dhb`), `7/24/04` 서식 수정(`awi`)

## 원문 미확인 사항

- `x <= 0`일 때 반환값(`0`, `NaN`, `Inf` 등) 및 `df <= 0`·비정수 `df` 입력 시 처리 방식: `미확인`
- `df`에 스칼라가 아닌 벡터·행렬을 전달했을 때의 오류 발생 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
