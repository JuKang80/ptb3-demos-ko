# QuestCreate — QUEST 적응형 역치 측정 구조체 초기화

> 📘 원문 번역본: [QuestCreate — 원문 충실 번역](../../docs-full-ko/Quest/QuestCreate.md)

사전 역치 추정치와 Weibull 심리측정 함수 매개변수, 내부 탐색 테이블을 담은 QUEST 구조체 `q`를 생성합니다.

## 자주 쓰는 예시

```matlab
tGuess = -1; tGuessSd = 3; pThreshold = 0.82;
beta = 3.5; delta = 0.01; gamma = 0.5;
q = QuestCreate(tGuess, tGuessSd, pThreshold, beta, delta, gamma);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tGuess` | 역치에 대한 사전 추정치 (보통 `log10` 대비 척도) | 필수 |
| `tGuessSd` | `tGuess`의 사전 표준편차 (로그 대비 기준 `3`처럼 넉넉히 권장) | 필수 |
| `pThreshold` | `response == 1` 확률로 정의한 목표 역치 기준 (예: 2AFC에서 `0.82`) | 필수 |
| `beta` | Weibull 심리측정 함수의 기울기 (일반적으로 `3.5`) | 필수 |
| `delta` | 관찰자가 무작위로 실수하는 시행 비율(lapse rate, 일반적으로 `0.01`) | 필수 |
| `gamma` | 강도가 `-inf`일 때의 우연 정답률(guess rate, 예: 2AFC에서 `0.5`) | 필수 |
| `grain` | 내부 탐색 테이블의 양자화 간격 | `0.01` |
| `range` | `tGuess` 중심 탐색 테이블 전체 폭 (`tGuess + (-range/2:grain:range/2)`) | `dim = 500` (`5`) |
| `plotIt` | 심리측정 함수 그래프 표시 여부 (`0`: 미표시, `1`: 표시) | `0` |

## 주의할 점

- **장비의 표시 한계에 맞춰 `tGuessSd`나 `range`를 좁히지 않습니다.** `range` 바깥은 사전 확률이 `0`으로 배제되므로 넉넉히 두고, 최대·최소 대비나 양자화 제약은 QUEST 밖에서 적용한 뒤 **실제로 제시한 강도**를 `QuestUpdate`에 전달합니다.
- 기존 QUEST 코드를 고치지 않고 특정 고정 강도 `tGuess`의 정답률만 측정하려면 `tGuessSd`를 `0.001`처럼 매우 작게 설정하고, 최종 역치 추정치 대신 `QuestTrials`로 정답률을 확인합니다.
- Weibull 수식은 `QuestRecompute`에만 들어 있으므로 다른 심리측정 함수로 확장할 때는 `QuestCreate`와 `QuestRecompute`만 파생 수정하면 나머지 QUEST 패키지를 그대로 쓸 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestCreate](https://psychtoolbox.org/docs/QuestCreate) · 확인: 2026-12-26 · 관련: [QuestUpdate](QuestUpdate.md), [QuestRecompute](QuestRecompute.md), [QuestMean](QuestMean.md), [QuestTrials](QuestTrials.md), [QuestBetaAnalysis](QuestBetaAnalysis.md)</sub>
