# QuestQuantile

- **원문 URL**: https://psychtoolbox.org/docs/QuestQuantile
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 사후 PDF 분위수 조회 및 신뢰구간 산출 예시, `quantileOrder` 생략 시 `q`에 저장된 최적 분위수 사용 원리, Pelli 1987 학회 발표 출처, `See`, 공식 소스 경로). 단, `q`가 벡터일 때의 동작 및 내부 보간 방식은 원문 미기재(`미확인`).

## 개요

`QuestQuantile`은 QUEST 구조체 `q`의 사후 확률밀도함수(posterior PDF)에서 지정한 분위수(quantile) 또는 다음 시행에 가장 많은 정보를 주는 최적 추천 강도를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestQuantile.m`)

```matlab
intensity = QuestQuantile(q, [quantileOrder])
```

- `quantileOrder`를 직접 지정해 사후 분포의 원하는 분위수를 구할 수 있습니다. 예를 들어 `0.5`는 중앙값(median)을 반환하며, `0.05`와 `0.95`로 두 번 호출하면 90% 신뢰구간(confidence interval)을 얻을 수 있습니다.
- `quantileOrder`를 생략하면 구조체 `q`에 저장된 기본 최적 분위수(`QuestCreate`가 `QuestRecompute`를 통해 미리 계산해 둔 값)를 사용합니다. 이 최적 분위수는 다음 시행에서 가장 정보량이 큰(most informative) 검사 강도를 산출합니다.
- 이 최적 분위수 선택 방법은 학회 발표(Pelli, D. G., 1987, *The ideal psychometric procedure*, *Investigative Ophthalmology & Visual Science*, 28(Suppl), 366; 미출판 연구)에 기반합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 사후 PDF와 최적 분위수 정보가 저장된 QUEST 구조체 |
| 입력 | `quantileOrder` | 선택 | 조회할 분위수(0과 1 사이 확률값, 예: `0.5`, `0.05`, `0.95`). 생략 시 `q`에 저장된 최적 `quantileOrder` 사용 |
| 출력 | `intensity` | - | 해당 분위수에 대응하는 자극 강도(생략 시 다음 시행 추천 강도) |

## 원문 미확인 사항

- `q`가 구조체 벡터이거나 `quantileOrder`가 벡터일 때의 처리 방식 및 `0`/`1` 경계값 처리: `미확인`
- 이산 테이블에서 분위수를 계산할 때의 보간 규칙: `미확인`

## 관련 함수

- `Quest`, `QuestCreate`, `QuestRecompute`, `QuestMean`, `QuestMode`
