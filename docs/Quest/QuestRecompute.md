# QuestRecompute

- **원문 URL**: https://psychtoolbox.org/docs/QuestRecompute
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 심리측정 함수 및 시행 이력 기반 PDF 재계산, Weibull 수식 및 사용자 정의 함수 확장 구조, `dim`·`grain`·`range` 테이블 구간 및 범위 초과 경고, `plotIt` 플롯 옵션, `See`, 공식 소스 경로). 단, `q`가 구조체 벡터일 때의 동작 및 `plotIt`에 `1` 외의 값을 넣었을 때의 동작은 원문 미기재(`미확인`).

## 개요

`QuestRecompute`는 구조체 `q`의 매개변수로 심리측정 함수를 다시 계산한 뒤, 누적된 시행 이력(`q.intensity`, `q.response`)을 이용해 사후 확률밀도함수(PDF)를 처음부터 재구성하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestRecompute.m`)

```matlab
q = QuestRecompute(q [, plotIt=0])
```

- 심리측정 함수의 매개변수를 변경한 직후에는 반드시 `QuestRecompute`를 호출해 내부 테이블과 PDF를 갱신해야 합니다.
- 선택 인자 `plotIt`을 `1`로 설정하면 현재 사용 중인 심리측정 함수를 그래프로 표시합니다(기본값 `0`).

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 매개변수와 시행 이력(`q.intensity`, `q.response`)을 담은 QUEST 구조체 |
| 입력 | `plotIt` | 선택 | `1`로 지정하면 사용 중인 심리측정 함수를 플롯함 (기본값 `0`) |
| 출력 | `q` | - | 심리측정 함수 테이블과 사후 PDF가 재계산된 QUEST 구조체 |

## Weibull 수식 및 사용자 정의 확장 구조

- `QuestCreate`가 `q`에 저장하는 Weibull 심리측정 함수 공식은 아래와 같으며(`x`는 역치 대비 상대 `log10` 대비), 이 수식은 오직 `QuestRecompute` 내부에만 존재합니다.

```matlab
p2 = delta*gamma + (1-delta)*(1 - (1-gamma)*exp(-10.^(beta*(x-xThreshold))));
```

- 나머지 모든 QUEST 함수는 `q`에 저장된 사전 계산 심리측정 함수를 참조할 뿐이며, `QuestRecompute`는 `QuestCreate`와 `QuestBetaAnalysis`(및 일부 사용자 프로그램)에서만 호출됩니다.
- 따라서 `Foo`라는 다른 심리측정 함수를 쓰고 싶다면 `QuestCreateFoo`, `QuestRecomputeFoo`, (필요 시) `QuestBetaAnalysisFoo`만 기존 함수에서 몇 줄 수정해 작성하면 나머지 QUEST 패키지를 그대로 사용할 수 있습니다.

## 내부 테이블(`dim`, `grain`, `range`) 주의사항

- `dim`은 `q` 내부 테이블이 저장할 수 있는 고유 강도 개수(예: `500`)이며, 간격 `grain`으로 초기 추정치 `tGuess` 중심의 구간 `tGuess+[-range/2:grain:range/2]`를 이룹니다.
- QUEST는 이 구간 바깥의 강도에 대해 사전 확률을 0(불가능한 역치 값)으로 가정합니다.
- `dim`을 크게 잡아 생기는 메모리·연산 비용은 대체로 미미하지만, 너무 작게 잡으면 실제로 가능한 역치 후보를 배제하게 됩니다. `QuestUpdate`에서 범위 초과(out-of-range) 경고가 발생한다면 설정한 `range`가 너무 좁다는 신호일 수 있습니다.

## 원문 미확인 사항

- `q`가 구조체 벡터일 때 일괄 재계산 지원 여부 및 `q.normalizePdf` 등 내부 정규화 플래그 상세: `미확인`

[역주] 원문 첫 문단 끝부분에 `(QuestRecompute`처럼 괄호가 닫히지 않은 미완성 문장 조각이 그대로 남아 있습니다.

## 관련 함수

- `QuestCreate`, `QuestUpdate`, `QuestQuantile`, `QuestMean`, `QuestMode`, `QuestSd`, `QuestSimulate`
