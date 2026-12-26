# QuestUpdate

- **원문 URL**: https://psychtoolbox.org/docs/QuestUpdate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 시행 이력(`q.intensity`, `q.response`) 상시 갱신, `q.updatePdf` 플래그에 따른 `q.pdf` 조건부 갱신, `QuestRecompute`를 통한 사후 재구성, `See`, 공식 소스 경로). 단, `response`의 허용 값(`0`/`1`)과 범위 초과 시 경고 조건 상세는 이 단독 페이지에 미기재(`미확인`).

## 개요

`QuestUpdate`는 완료된 시행의 실제 자극 강도(`intensity`)와 관찰자 반응(`response`)을 QUEST 구조체 `q`에 반영해 갱신하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestUpdate.m`)

```matlab
q = QuestUpdate(q, intensity, response)
```

- 시행 이력인 `q.intensity`와 `q.response`는 **항상** 갱신됩니다.
- 반면 사후 확률밀도함수 `q.pdf`는 `q.updatePdf`가 참(`true`)일 때만 즉시 갱신됩니다.
- `q.pdf` 갱신을 꺼 두었거나 나중에 다시 계산해야 할 때는 언제든 `QuestRecompute`를 호출해 누적된 시행 이력으로부터 `q.pdf`를 처음부터 다시 만들 수 있습니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 갱신할 QUEST 구조체 |
| 입력 | `intensity` | 필수 | 해당 시행에서 실제로 제시한 자극 강도 |
| 입력 | `response` | 필수 | 해당 시행에서의 관찰자 반응 |
| 출력 | `q` | - | 시행 이력(및 조건부로 `q.pdf`)이 갱신된 QUEST 구조체 |

## 원문 미확인 사항

- `response`에 허용되는 정확한 값의 집합(예: `0`과 `1` 외 정수 또는 논리형 허용 여부): `미확인`
- `intensity`가 `q`의 내부 테이블 범위를 벗어났을 때 발생하는 경고 조건 및 PDF 클램핑 방식: `미확인` (`QuestCreate`·`QuestRecompute` 문서에 범위 초과 경고 발생 사실만 언급)

## 관련 함수

- `Quest`, `QuestRecompute`, `QuestCreate`, `QuestQuantile`, `QuestMean`
