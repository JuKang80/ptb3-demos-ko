# ChiSqrCumulative

- **원문 URL**: https://psychtoolbox.org/docs/ChiSqrCumulative
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 카이제곱 누적분포함수 정의, 입력 크기 규칙, 검증 예시, 불완전 감마 함수 기반 계산 방식, 참고 문헌 및 저자 정보, 공식 소스 경로). 단, `X2 < 0` 또는 `v <= 0` 경계 입력 처리와 수치 정밀도 한계는 원문 미기재(`미확인`).

## 개요

`ChiSqrCumulative`는 자유도 `v`인 **카이제곱(chi-squared) 누적분포함수(CDF)**를 계산하여, 카이제곱 통계량이 `X2` 이하일 확률 `P(X2|v)`를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/ChiSqrCumulative.m`)

```matlab
prob = ChiSqrCumulative(X2, v)
```

- 단위 분산(unit-variance)을 갖는 정규분포 확률변수 `v`개의 제곱합이 `X2` 이하가 될 확률을 계산합니다.
- 내부적으로 Press et al.(*Numerical Recipes*) 식 `(6.2.17)`에 제시된 **불완전 감마 함수(Incomplete Gamma function)**를 이용해 계산합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `X2` | 카이제곱 값. `v`와 같은 크기의 행렬이거나 스칼라 가능 |
| 입력 | `v` | 자유도(degrees of freedom). `X2`와 같은 크기의 행렬이거나 스칼라 가능 |
| 출력 | `prob` | 관측된 카이제곱 값이 `X2` 이하일 누적 확률 `P(X2|v)` |

- **[역주]** 원문 문장 `"X2 and v may be matrices of the same size size, or either may be a scalar."`에 `"size"`가 중복 표기되어 있습니다.

## 사용 예제

```matlab
% 자유도 2에서 95% 신뢰 경계 검증 (약 0.9500 반환)
prob = ChiSqrCumulative(5.99, 2);
```

- 원문은 이 결과가 Abramowitz & Stegun Table 26.8과도 교차 검증되었음을 명시합니다.

## 참고 문헌 및 출처

- Press et al., *Numerical Recipes*, Cambridge, 1986 (eq. `6.2.17`)
- Abramowitz & Stegun, *Handbook of Mathematical Functions*, Dover, 1972 (Table 26.8)
- 저자: Peter R. Shaw (Woods Hole Oceanographic Institution, 1990년 3월)

## 원문 미확인 사항

- `X2 < 0` 또는 자유도 `v <= 0`(또는 비정수 자유도) 입력 시의 반환값 및 오류 처리: `미확인`
- 극단적인 `X2`·`v` 값에서의 부동소수점 언더플로/수치 정밀도 한계: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
