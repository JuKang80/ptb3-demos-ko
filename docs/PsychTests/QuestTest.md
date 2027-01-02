# QuestTest — QUEST 적응형 역치 추정 시뮬레이션 테스트

> 📘 원문 번역본: [QuestTest — 원문 충실 번역](../../docs-full-ko/PsychTests/QuestTest.md)

`QuestDemo`를 확장해 여러 심리측정 함수 기울기(`beta = 1.5 ~ 5.5`) 조건에서 QUEST 역치 추정 알고리즘의 정확도와 편향을 몬테카를로 시뮬레이션으로 평가하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
QuestTest;  % beta 1.5~5.5 조건별 QUEST 역치 추정 평균·표준편차 시뮬레이션 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 시뮬레이션 파라미터와 알고리즘은 파일 내부 코드로 설정 | — |

## 주의할 점

- 스크립트 내부 5줄의 주석을 전환해 세 가지 QUEST 절차를 비교할 수 있습니다: `QuestMode`(Watson & Pelli 1983, 사후분포 최빈값), `QuestMean`(King-Smith et al. 1994, 사후분포 평균), `QuestQuantile`+`QuestMean`(Pelli 1987, 최적 분위수 시행·사후 평균 추정).
- 시뮬레이션 관찰자는 `beta = 3.5`, `gamma = 0.03`, `delta = 0.01`의 LogWeibull 함수를 따르며, 표본 범위 `{-30, 30} dB`(간격 `0.5 dB`), 사전분포 표준편차 `12 dB` 조건으로 조건별 반복 시뮬레이션을 실행하므로 완료까지 다소 시간이 걸립니다.
- 파일 위치는 `Psychtoolbox/PsychTests/QuestTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestTest](https://psychtoolbox.org/docs/QuestTest) · 확인: 2026-12-26 · 관련: [QuestDemo](../Quest/QuestDemo.md), [QuestCreate](../Quest/QuestCreate.md), [QuestMode](../Quest/QuestMode.md), [QuestMean](../Quest/QuestMean.md), [QuestQuantile](../Quest/QuestQuantile.md), [QuestSimulate](../Quest/QuestSimulate.md), [QuestUpdate](../Quest/QuestUpdate.md)</sub>
