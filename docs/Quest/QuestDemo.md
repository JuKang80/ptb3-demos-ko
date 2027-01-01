# QuestDemo — QUEST 베이지안 적응형 역치 추정 입문 데모

> 📘 원문 번역본: [QuestDemo — 원문 충실 번역](../../docs-full-ko/Quest/QuestDemo.md)

Watson & Pelli(1983) 기반 베이지안 적응형 역치 추정 도구 상자(QUEST)의 표준 실험 루프와 3가지 추천·추정 절차(`QuestMode`, `QuestMean`, `QuestQuantile`)를 직접 실행해 비교하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
% 명령 창에서 대화형 QUEST 시뮬레이션 데모 실행
QuestDemo;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 명령 창에서 바로 실행해 사전 추정치 입력 후 시뮬레이션으로 QUEST 절차 체험 | — |

## 주의할 점

- `QuestDemo.m` 내부 5줄의 주석을 전환해 3가지 절차(`QuestMode` 최빈값, `QuestMean` 평균, `QuestQuantile` 검사 + `QuestMean` 최종 추정)를 비교할 수 있으며, 매 시행은 `QuestQuantile`로 검사하고 최종 추정치는 `QuestMean`을 쓰는 방식(Pelli, 1987)이 이상적 절차로 권장됩니다.
- QUEST는 자극을 강제하는 도구가 아니라 **"친절한 조언자(friendly adviser)"**이므로, 추천 강도에 장비 한계·양자화를 반영한 뒤 `QuestUpdate`에는 **실제로 제시한 강도**와 반응을 기록합니다.
- 역치 측정용 데이터는 심리측정 함수의 가파른 중앙 구간에 집중되어 `beta` 추정에 부적합하므로, `beta`를 정확히 구하려면 양쪽 모서리 구간을 포함한 여러 강도 수준에서 충분한 시행(예: 수준당 100시행)을 수집해 `QuestBetaAnalysis` 등으로 분석합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestDemo](https://psychtoolbox.org/docs/QuestDemo) · 확인: 2026-12-26 · 관련: [QuestCreate](QuestCreate.md), [QuestUpdate](QuestUpdate.md), [QuestMean](QuestMean.md), [QuestMode](QuestMode.md), [QuestQuantile](QuestQuantile.md), [QuestSd](QuestSd.md), [QuestBetaAnalysis](QuestBetaAnalysis.md)</sub>
