# QuestSd

- **원문 URL**: https://psychtoolbox.org/docs/QuestSd
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 역치 사후 분포의 표준편차 반환, 벡터 입력 처리, `See`, 공식 소스 경로). 단, PDF 정규화 여부·빈 이력 시 반환값 및 다차원 구조체 배열 지원 여부는 원문 미기재(`미확인`).

## 개요

`QuestSd`는 QUEST 역치 사후 분포(posterior PDF)의 표준편차(`sd`)를 계산해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestSd.m`)

```matlab
sd = QuestSd(q)
```

- 입력 `q`가 QUEST 구조체 벡터이면 반환값 역시 `q`와 같은 크기의 벡터로 반환됩니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | QUEST 구조체 또는 QUEST 구조체 벡터 |
| 출력 | `sd` | - | 역치 사후 분포의 표준편차 (`q`가 벡터이면 같은 크기의 벡터) |

## 원문 미확인 사항

- `q.pdf`가 비정규화 상태이거나 합이 0일 때의 처리 및 2차원 이상 구조체 배열 지원 여부: `미확인`

[역주] 원문 시그니처의 반환 변수명은 `sd`이지만, 두 번째 문장에는 `"the returned t is a vector of the same size"`처럼 `QuestMean`의 문구를 그대로 복사한 것으로 보이는 `t` 오기가 남아 있습니다.

## 관련 함수

- `Quest`, `QuestMean`, `QuestMode`, `QuestQuantile`
