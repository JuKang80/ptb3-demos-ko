# QuestDemo

- **원문 URL**: https://psychtoolbox.org/docs/QuestDemo
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (QUEST 베이지안 적응형 역치 추정 개요, 3가지 QUEST 변형 절차 비교, 표준 실험 루프 및 "조언자"로서의 QUEST 활용 원칙, `beta` 추정 전략과 데이터 수집 주의사항, 참고문헌, 공식 소스 경로). 단, 데모 스크립트 내부의 구체적 주석 해제 줄 번호·시뮬레이션 기본 매개변수 값은 이 문서에 미기재(`미확인`).

## 개요

`QuestDemo`는 Psychtoolbox의 베이지안 적응형 역치 추정 도구 상자(QUEST)의 핵심 원리와 사용 조언을 설명하고, 3가지 QUEST 절차를 직접 비교·실행해 볼 수 있는 입문 데모 스크립트입니다. (공식 경로: `Psychtoolbox/Quest/QuestDemo.m`)

- QUEST는 Watson & Pelli(1983)가 제안한 역치(신호 강도) 추정 절차를 MATLAB 함수 집합으로 구현한 자급형(self-contained) 도구 상자로, MATLAB 5 이상에서 동작합니다.
- 공식 배포 안내: `https://psychtoolbox.org/` (및 Pelli 연구실 배포 페이지).

## 데모에서 전환 가능한 3가지 QUEST 절차

`QuestDemo.m` 내부의 5줄을 주석 처리/해제하면 아래 세 가지 역치 추정 절차를 전환해 실행할 수 있습니다.

1. **`QuestMode` (Watson & Pelli, 1983 원안)**: 매 시행을 사후 PDF의 최빈값(mode)에서 검사합니다. 원래 최종 추정치는 사후 PDF에서 사전 PDF를 나눈 최대우도(ML) 최빈값이었으나, 후속 경험상 사전 분포를 나누지 않고 사후 PDF의 최빈값을 그대로 쓰는 편이 더 낫다고 안내합니다.
2. **`QuestMean` (King-Smith et al., 1994 개선안)**: 매 시행의 검사 강도와 최종 추정치 모두 사후 PDF의 평균(mean)을 사용합니다.
3. **`QuestQuantile` & `QuestMean` (Pelli, 1987 이상적 절차)**: 매 시행은 최적 분위수(quantile)에서 검사하고, 최종 역치 추정치는 사후 PDF의 평균(mean)을 사용합니다.

## 표준 실험 흐름과 "친절한 조언자" 원칙

1. `QuestCreate`로 역치의 사전 추정치와 표준편차(SD)를 지정해 구조체 `q`를 초기화합니다.
2. 보통 약 40시행 동안 다음을 반복합니다.
   - `QuestMode`, `QuestMean`, `QuestQuantile` 중 하나를 호출해 다음 시행의 추천 강도를 묻습니다.
   - 추천값을 참고하되, 장비의 최대·최소 한계, 이산 양자화 값, 동일 강도 반복 회피 등 실험 제약을 고려해 실제 제시할 자극 강도를 직접 결정합니다(일부 자극은 제시 후에야 정확한 강도가 확정되기도 함).
   - 시행 완료 후 **실제로 제시한 강도**와 관찰자 반응을 `QuestUpdate`에 전달해 `q`에 기록합니다.
3. 모든 시행이 끝나면 사후 PDF의 평균(`QuestMean`)과 표준편차(`QuestSd`) 등으로 최종 역치 추정치를 구합니다.

- 원문은 QUEST가 명령을 내리는 도구가 아니라 데이터를 정리하고 통계를 분석해 주는 **"친절한 조언자(friendly adviser)"**이며, 실제 자극 선택의 주도권은 항상 실험자에게 있음을 강조합니다.

## `beta` 기울기 추정과 데이터 수집 주의사항

- Michelson 대비를 사용하는 많은 2AFC 탐지(detection) 과제에서 심리측정 함수의 `beta`는 다양한 표적과 조건에 걸쳐 대략 `3` 근처로 나타납니다(Nachmias, 1981).
- 특정 실험 조건의 `beta`를 추정할 때 `QuestBetaAnalysis`를 쓸 수 있으나, 역치와 `beta` 두 자유 매개변수만 다루는 제한적 옵션으로 보아야 합니다. 더 많은 자유도로 Weibull 함수를 적합하려면 범용 최대우도 적합(maximum likelihood fitting) 도구를 쓴 뒤, 역치 외 매개변수를 고정해 QUEST를 운용하는 흐름이 일반적입니다.
- **데이터 수집 목적의 차이**: 역치 추정을 위해 모은 데이터는 S자형 심리측정 함수의 가장 가파른 상승 구간에 집중되어 있어 `beta` 추정에는 적합하지 않습니다. `beta`를 정확히 추정하려면 먼저 역치를 대략 파악한 뒤, 상승이 시작되고 끝나는 양쪽 모서리(corners) 구간을 포함해 여러 강도 수준마다 많은 시행(예: 수준당 100시행)을 수집해 플롯하고 `QuestBetaAnalysis` 등에 입력해야 합니다.

## 주요 참고문헌

- Farell, B., & Pelli, D. G. (1999). *Psychophysical methods, or how to measure threshold, and why.* In *A Practical Guide to Vision Research* (pp. 129–136). Oxford University Press.
- King-Smith, P. E., Grigsby, S. S., Vingrys, A. J., Benes, S. C., & Supowit, A. (1994). *Vision Res*, 34(7), 885–912.
- Nachmias, J. (1981). *Vision Res*, 21(2), 215–223.
- Pelli, D. G. (1987). *Investigative Ophthalmology & Visual Science*, 28(Suppl), 366.
- Pelli, D. G., & Farell, B. (1994). *Psychophysical methods.* In *Handbook of Optics*, 2nd ed. (Vol. I). McGraw-Hill.
- Watson, A. B., & Pelli, D. G. (1983). *Percept Psychophys*, 33(2), 113–120.

## 원문 미확인 사항

- `QuestDemo.m` 내부에서 주석 전환 대상이 되는 5줄의 정확한 코드 내용과 기본 시뮬레이션 설정값: `미확인`

[역주] 원문 본문에는 `QuestQuantile))`처럼 닫는 괄호가 중복된 오타가 있으며, 참고문헌 `Pelli & Farell (1994)`의 페이지 범위가 `pp. 29.21-29.13`으로 역순 표기되어 있습니다. 또한 원문 내 비보안(`http`) 공식 사이트 안내는 본 문서에서 HTTPS(`https://psychtoolbox.org/`)로 표기했습니다.

## 관련 함수

- `Quest`, `QuestCreate`, `QuestUpdate`, `QuestMean`, `QuestMode`, `QuestQuantile`, `QuestSd`, `QuestBetaAnalysis`
