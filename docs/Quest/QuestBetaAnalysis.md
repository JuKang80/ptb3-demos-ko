# QuestBetaAnalysis

- **원문 URL**: https://psychtoolbox.org/docs/QuestBetaAnalysis
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `beta` 자유 매개변수 분석 및 `alpha`(`logC`)·`beta` 평균 추정치 출력, `gamma` 고정 동작, PDF 정규화 비활성화로 인한 약 1,000시행 언더플로우 주의사항, `See`, 공식 소스 경로). 단, `fid` 생략 시 기본 출력 대상 및 `beta` 탐색 격자 범위·단계는 원문 미기재(`미확인`).

## 개요

`QuestBetaAnalysis`는 `beta`(심리측정 함수의 기울기)를 자유 매개변수로 두고 QUEST 데이터를 분석해 `alpha`(`logC` 기준 역치)와 `beta`의 평균 추정치를 추정·출력하는 저수준 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestBetaAnalysis.m`)

```matlab
betaEstimate = QuestBetaAnalysis(q, [fid])
```

- `fid`가 가리키는 파일(들)에 `alpha`(`logC`)와 `beta`의 평균 추정치를 출력합니다.
- `gamma`(우연 정답률)는 사용자가 사전에 고정해 둔 값을 그대로 유지합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 시행 기록이 누적된 QUEST 구조체(또는 구조체 벡터) |
| 입력 | `fid` | 선택 | 분석 결과를 출력할 파일 식별자(또는 식별자 목록) |
| 출력 | `betaEstimate` | - | 추정된 `beta` 값 |

## 시행 수 및 수치 언더플로우 주의사항

- `QuestBetaAnalysis`에서는 `QuestRecompute`에 의한 PDF(확률밀도함수) 정규화(normalization)가 비활성화됩니다. 전체 `q` 벡터에 걸쳐 공통으로 정규화해야 하기 때문입니다.
- 정규화가 꺼져 있으므로 시행 수가 **약 1,000회**에 가까워지면 PDF가 수치 언더플로우(underflow)를 일으키기 쉽습니다.
- 확률이 0으로 떨어져 제외된 `beta` 후보 값이 생기면 출력 메시지에 경고가 표시되므로, 0-확률 경고를 피하려면 시행 수를 약 1,000회 미만으로 유지하는 것이 권장됩니다.

## 원문 미확인 사항

- `fid`를 생략했을 때의 기본 출력 대상(예: 명령 창 `1`) 및 다중 `fid` 전달 형식: `미확인`
- 내부적으로 탐색하는 `beta` 후보 값의 범위와 간격, 그리고 `q`가 벡터일 때의 `betaEstimate` 반환 형태: `미확인`

## 관련 함수

- `Quest`, `QuestRecompute`
