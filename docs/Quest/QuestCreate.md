# QuestCreate

- **원문 URL**: https://psychtoolbox.org/docs/QuestCreate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 추상 강도 척도 및 Weibull 심리측정 함수 수식, 사용자 정의 심리측정 함수 확장 구조, `tGuessSd`·`range`를 넉넉히 설정해야 하는 이유와 고정 강도 정답률 측정 예외, 전체 입력 매개변수 설명, `See`, 공식 소스 경로). 단, 선택 인자 `grain`·`range`·`plotIt`의 정확한 기본값과 `plotIt` 세부 동작은 이 단독 페이지에 미기재(`미확인`).

## 개요

`QuestCreate`는 역치(threshold) 측정에 필요한 사전 분포, 심리측정 함수 매개변수, 내부 탐색 테이블을 모두 담은 QUEST 구조체 `q`를 생성·초기화하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestCreate.m`)

```matlab
q = QuestCreate(tGuess, tGuessSd, pThreshold, beta, delta, gamma, [grain], [range], [plotIt])
```

- 역치 `t`는 추상적인 강도(intensity) 척도 위에서 측정되며, 보통 상용로그 대비(`log10` contrast)에 대응합니다.
- 구조체 `q`에는 아래의 Weibull 심리측정 함수 매개변수가 저장됩니다(`x`는 역치 대비 상대 `log10` 대비).

```matlab
p2 = delta*gamma + (1-delta)*(1 - (1-gamma)*exp(-10.^(beta*(x-xThreshold))));
```

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `tGuess` | 필수 | 역치에 대한 사전 추정치(prior threshold estimate) |
| 입력 | `tGuessSd` | 필수 | `tGuess`에 부여하는 사전 표준편차. 넉넉하게 설정하는 것이 권장됨 (예: 로그 대비 척도에서 `3`) |
| 입력 | `pThreshold` | 필수 | `response == 1` 확률로 정의한 역치 기준. 테이블 중앙(역치)이 `pThreshold`가 되도록 심리측정 함수에 강도 오프셋이 적용됨 |
| 입력 | `beta` | 필수 | Weibull 함수의 기울기(steepness) 제어 매개변수. 일반적으로 `3.5` |
| 입력 | `delta` | 필수 | 관찰자가 무작정(blindly) 반응하는 시행 비율(lapse rate). 일반적으로 `0.01` |
| 입력 | `gamma` | 필수 | 강도가 `-inf`일 때 `response == 1`이 나올 비율(우연 정답률, guess rate) |
| 입력 | `grain` | 선택 | 내부 테이블의 양자화 간격(step size). 예: `0.01` |
| 입력 | `range` | 선택 | 내부 테이블이 저장할 최대·최소 강도 차이. 예: `5`. 초기 추정치 `tGuess` 중심으로 `tGuess+(-range/2:grain:range/2)` 구간을 구성해 내부 크기 `dim`(예: `500`)을 결정함 |
| 입력 | `plotIt` | 선택 | 심리측정 함수 플롯 여부 지정용 선택 인자 (상세 동작은 이 페이지 원문 `미확인`; `QuestRecompute` 참고) |
| 출력 | `q` | - | 초기화된 QUEST 구조체 |

## `tGuessSd`와 `range` 설정 원칙 (핵심 주의사항)

- **실험 장치의 표시 한계로 `tGuessSd`나 `range`를 좁히지 말 것**: `tGuessSd`와 `range`는 실제 제시 가능한 강도 범위를 제한하는 용도가 아니라 연구자의 사전 믿음(prior)을 넓게 열어 두는 용도입니다(예: 로그 대비 기준 `tGuessSd = 3`, `range = 5`).
- **제안값과 실제 제시값 분리**: QUEST가 매 시행 반환하는 값은 어디까지나 제안(suggestion)입니다. 최대·최소 대비나 양자화 같은 장비 제약은 QUEST 바깥에서 직접 적용한 뒤, `QuestUpdate`에는 **실제로 제시한 강도**와 관찰자 반응을 전달해야 합니다.
- **범위 부족의 비용**: QUEST는 `tGuess+(-range/2:grain:range/2)` 바깥 강도의 사전 확률을 0으로 간주합니다. `range`를 넓히면 약간의 저장·계산 비용만 늘어나지만, 너무 좁히면 실제 가능한 역치 값을 원천 배제하게 됩니다. `QuestUpdate`에서 범위 초과(out-of-range) 경고가 뜨면 `range`가 너무 좁다는 신호일 수 있습니다.
- **예외 — 특정 강도의 정답률(proportion correct)만 측정할 때**: 기존 QUEST 기반 실험 코드를 고치지 않고 고정된 강도 `tGuess`에서 정답률만 측정하려면, `tGuessSd`를 사실상 0에 가깝게(예: `0.001`) 줄이면 모든 시행이 `tGuess`에 고정됩니다. 이때 최종 QUEST 역치 추정치는 초기 추정치를 되풀이할 뿐이므로 무시하고, `QuestTrials`나 `fprintf`로 최종 정답률을 확인합니다.

## 다른 심리측정 함수로 확장하기

- Weibull 수식 자체는 오직 `QuestRecompute`에만 들어 있으며, `QuestRecompute`는 `QuestCreate`와 `QuestBetaAnalysis`(및 일부 사용자 코드)에서만 호출됩니다.
- 나머지 QUEST 함수들은 `q`에 미리 계산·저장된 심리측정 함수 테이블만 사용하므로, `Foo`라는 다른 심리측정 함수를 쓰고 싶다면 `QuestCreateFoo`, `QuestRecomputeFoo`(필요 시 `QuestBetaAnalysisFoo`)만 몇 줄 수정해 만들면 나머지 QUEST 패키지를 그대로 활용할 수 있습니다.

## 원문 미확인 사항

- 선택 인자 `grain`, `range`, `plotIt` 생략 시 기본값 및 `plotIt`의 허용 값(`0`/`1` 등): `미확인`
- 반환 구조체 `q`의 전체 필드 목록과 자료형: `미확인`

## 관련 함수

- `Quest`, `QuestRecompute`, `QuestUpdate`, `QuestBetaAnalysis`, `QuestTrials`
