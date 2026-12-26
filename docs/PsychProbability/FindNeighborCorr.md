# FindNeighborCorr

- **원문 URL**: https://psychtoolbox.org/docs/FindNeighborCorr
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 데이터셋 내 최근접 이웃 상관 계산 역할, 공식 소스 경로). 단, 입력 행렬 `X`의 행·열 차원 의미, 이웃(neighbor)의 정의(인접 행/열 vs 공간·시간 최근접점) 및 반환값의 형식은 원문 미기재(`미확인`).

## 개요

`FindNeighborCorr`는 데이터셋 `X`에서 **최근접 이웃 상관(nearest neighbor correlation)**을 계산해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/FindNeighborCorr.m`)

```matlab
corr = FindNeighborCorr(X)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `X` | 최근접 이웃 상관을 계산할 데이터셋 |
| 출력 | `corr` | 계산된 최근접 이웃 상관계수(또는 상관 결과) |

## 원문 미확인 사항

- `X`의 차원 규약(벡터·2차원 행렬·다차원 배열 지원 여부 및 행/열의 의미): `미확인`
- "최근접 이웃(nearest neighbor)"의 구체적 정의(배열 인덱스상 인접 원소인지, 유클리드 거리 기준 최근접점인지)와 경계 처리 방식: `미확인`
- 반환값 `corr`이 스칼라 상관계수인지 벡터·행렬인지 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
