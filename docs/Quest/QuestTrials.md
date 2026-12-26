# QuestTrials

- **원문 URL**: https://psychtoolbox.org/docs/QuestTrials
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정렬된 강도·반응 빈도 요약 반환, 선택 인자 `binsize` 반올림 그룹화, 공식 출력 예제, `See`, 공식 소스 경로). 단, 반환 구조체 `trial`의 전체 필드 정의 및 `binsize` 생략 시 기본 처리 방식은 원문 미기재(`미확인`).

## 개요

`QuestTrials`는 QUEST 구조체 `q`에 기록된 시행 이력을 강도 순으로 정렬하고, 각 강도별 반응 빈도를 집계해 반환하는 저수준 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestTrials.m`)

```matlab
trial = QuestTrials(q, [binsize])
```

- 선택 인자 `binsize`를 지정하면 각 시행의 강도를 가장 가까운 `binsize`의 배수로 반올림해 묶어 집계합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 시행 이력이 저장된 QUEST 구조체 |
| 입력 | `binsize` | 선택 | 강도를 구간별로 묶을 때 사용하는 반올림 단위 (예: `0.1`) |
| 출력 | `trial` | - | 정렬된 강도(`intensity`)와 반응 빈도(`responses`) 등을 담은 결과 구조체 |

## 사용 예제

공식 문서가 제시하는 결과 표 출력 예제는 다음과 같습니다.

```matlab
t = QuestTrials(q, 0.1);
fprintf(' intensity     p fit         p    trials\n');
disp([t.intensity; QuestP(q, t.intensity-logC); (t.responses(2,:)./sum(t.responses)); sum(t.responses)]');
```

## 원문 미확인 사항

- `trial.responses` 행렬의 행별 의미(예: 1행 = 오답 `0`, 2행 = 정답 `1` 추정) 및 `trial` 구조체의 기타 필드 존재 여부: `미확인`
- `binsize`를 생략하거나 `0`을 전달했을 때의 정확한 집계 동작: `미확인`

## 관련 함수

- `Quest`, `QuestP`, `QuestCreate`
