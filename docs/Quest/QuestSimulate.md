# QuestSimulate

- **원문 URL**: https://psychtoolbox.org/docs/QuestSimulate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 실제 역치 `tActual`을 가진 가상 관찰자의 반응 시뮬레이션, 선택 인자 `plotIt`의 모드 1·2 시각화 동작, `See`, 공식 소스 경로). 단, `response`의 구체적 반환값(`0`/`1`) 및 내부 난수 생성 방식은 원문 미기재(`미확인`).

## 개요

`QuestSimulate`는 실제 역치가 `tActual`인 가상 관찰자에게 자극 강도 `intensity`를 제시했을 때의 반응을 시뮬레이션해 반환하는 저수준 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestSimulate.m`)

```matlab
response = QuestSimulate(q, intensity, tActual [, plotIt])
```

- 실험 스크립트를 실제 참가자 없이 검증하거나 QUEST 수렴 성능을 시험할 때 유용합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | 심리측정 함수 정보가 담긴 QUEST 구조체 |
| 입력 | `intensity` | 필수 | 시뮬레이션할 자극 강도 |
| 입력 | `tActual` | 필수 | 가상 관찰자의 실제 역치(true threshold) |
| 입력 | `plotIt` | 선택 | 시각화 옵션. 기본값은 플롯 없음(`0`). `0`이 아닌 값을 주면 시뮬레이션 세션을 그래프로 표시함 |
| 출력 | `response` | - | 시뮬레이션된 관찰자의 반응 |

## `plotIt` 시각화 옵션

- **기본값 (생략 또는 `0`)**: 아무 그래프도 그리지 않습니다.
- **`plotIt == 1`**: 가상 관찰자의 심리측정 함수와 QUEST 시행 배치·반응을 표시하되, 이전 시행은 검정(black), 현재 시행은 긍정 반응이면 초록(green), 부정 반응이면 빨강(red)으로 나타냅니다.
- **`plotIt == 2`**: 모든 시행을 긍정 반응(초록)과 부정 반응(빨강)으로 색상 구분해 표시합니다.

## 원문 미확인 사항

- `response`의 정확한 자료형과 인코딩(예: `0`/`1` 스칼라) 및 사용 중인 난수 생성기: `미확인`
- `plotIt`에 `1`, `2` 이외의 0이 아닌 값을 전달했을 때의 동작: `미확인`

[역주] 원문 시그니처의 두 번째 인자 이름은 `intensity`이지만 본문 설명에는 `tTest`로 표기되어 있으며, `"observers response"`에서 소유격 아포스트로피(`observer's`)가 빠져 있습니다.

## 관련 함수

- `Quest`, `QuestUpdate`, `QuestDemo`, `QuestRecompute`
