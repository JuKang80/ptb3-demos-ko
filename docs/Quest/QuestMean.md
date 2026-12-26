# QuestMean

- **원문 URL**: https://psychtoolbox.org/docs/QuestMean
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 사후 PDF 평균 역치 추정치 반환, 벡터 입력 처리, `See`, 공식 소스 경로). 단, PDF 합이 0이거나 정규화되지 않은 경우의 내부 처리 및 다차원 배열 입력 지원 여부는 원문 미기재(`미확인`).

## 개요

`QuestMean`은 QUEST 사후 확률밀도함수(posterior PDF)의 평균(mean)으로 계산한 역치 추정치를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestMean.m`)

```matlab
t = QuestMean(q)
```

- 공식 `Quest` 색인 페이지(`https://psychtoolbox.org/docs/Quest`)에서는 Pelli(1987)와 King-Smith et al.(1994)이 권장하는 최종 역치 추정 방식으로 안내합니다.
- 입력 `q`가 QUEST 구조체 벡터이면, 반환값 `t` 역시 같은 크기의 벡터로 반환됩니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | QUEST 구조체 또는 QUEST 구조체 벡터 |
| 출력 | `t` | - | 사후 PDF의 평균 역치 추정치 (`q`가 벡터이면 같은 크기의 벡터) |

## 원문 미확인 사항

- `q.updatePdf`가 꺼져 `q.pdf`가 최신 상태가 아닐 때의 동작 및 2차원 이상 구조체 배열 지원 여부: `미확인`

## 관련 함수

- `Quest`, `QuestMode`, `QuestQuantile`, `QuestSd`
