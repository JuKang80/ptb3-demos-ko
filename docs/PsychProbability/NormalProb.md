# NormalProb

- **원문 URL**: https://psychtoolbox.org/docs/NormalProb
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 단변량 정규분포의 중심·폭 기반 구간 확률 계산 역할, 공식 소스 경로). 단, 벡터/행렬 입력 브로드캐스팅 규칙, `width <= 0` 및 `var <= 0` 경계 입력 처리와 내부 `NormalCumulative` 호출 여부는 원문 미기재(`미확인`).

## 개요

`NormalProb`는 평균 `u`와 분산 `var`를 갖는 단변량 정규분포 `N(u, var)`의 확률변수가 구간 `[center - width/2, center + width/2]` 안에 놓일 확률을 계산하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/NormalProb.m`)

```matlab
probs = NormalProb(center, width, u, var)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `center` | 확률을 계산할 구간의 중심값 |
| 입력 | `width` | 구간의 전체 폭(`center - width/2`부터 `center + width/2`까지) |
| 입력 | `u` | 단변량 정규분포의 평균 |
| 입력 | `var` | 단변량 정규분포의 분산 |
| 출력 | `probs` | 해당 구간 안에 값이 떨어질 확률 |

## 원문 미확인 사항

- `center`, `width`, `u`, `var`에 벡터·행렬을 전달할 수 있는지 여부 및 크기 일치 규칙: `미확인`
- `width <= 0` 또는 `var <= 0`일 때의 반환값 및 오류 처리: `미확인`
- 내부적으로 `NormalCumulative`를 호출해 양 끝점 CDF 차이를 계산하는지 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
