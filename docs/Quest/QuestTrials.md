# QuestTrials — QUEST 시행 이력을 강도별로 정렬·집계

> 📘 원문 번역본: [QuestTrials — 원문 충실 번역](../../docs-full-ko/Quest/QuestTrials.md)

QUEST 구조체 `q`에 누적된 시행 이력을 강도 순으로 정렬하고 각 강도별 반응 빈도를 요약 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
trial = QuestTrials(q, 0.1);
pObserved = trial.responses(2, :) ./ sum(trial.responses);
trialCount = sum(trial.responses);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 시행 이력이 저장된 QUEST 구조체 | 필수 |
| `binsize` | 강도를 구간별로 묶을 반올림 단위 (예: `0.1`) | 구간 반올림 미적용 |

## 주의할 점

- `binsize`를 지정하면 각 시행 강도를 가장 가까운 `binsize` 배수로 반올림해 묶어 집계하므로, 연속 강도 데이터의 정답률 표나 심리측정 곡선을 깔끔하게 정리할 때 유용합니다.
- 반환 구조체의 `trial.intensity`와 `trial.responses`를 `QuestP(q, trial.intensity - threshold)`와 나란히 출력하면 관측 정답률과 적합 모델 예측값을 바로 대조할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestTrials](https://psychtoolbox.org/docs/QuestTrials) · 확인: 2026-12-26 · 관련: [QuestP](QuestP.md), [QuestCreate](QuestCreate.md), [QuestUpdate](QuestUpdate.md)</sub>
