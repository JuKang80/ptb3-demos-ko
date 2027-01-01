# QuestRecompute — 매개변수·시행 이력으로 QUEST PDF 재계산

> 📘 원문 번역본: [QuestRecompute — 원문 충실 번역](../../docs-full-ko/Quest/QuestRecompute.md)

QUEST 구조체 `q`의 매개변수로 심리측정 함수를 다시 만들고, 누적된 시행 이력(`q.intensity`, `q.response`)을 바탕으로 사후 확률밀도함수(PDF)를 처음부터 재구성합니다.

## 자주 쓰는 예시

```matlab
q.beta = 3.0;
q = QuestRecompute(q);
q = QuestRecompute(q, 1); % 심리측정 함수 그래프 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 매개변수와 시행 이력(`q.intensity`, `q.response`)을 담은 QUEST 구조체 | 필수 |
| `plotIt` | 현재 심리측정 함수 그래프 표시 여부 (`0`: 미표시, `1`: 표시) | `0` |

## 주의할 점

- `q`의 심리측정 함수 매개변수를 수정했거나 `q.updatePdf`를 끈 채 시행을 기록한 뒤에는 반드시 `QuestRecompute`를 호출해 내부 테이블과 PDF를 갱신합니다.
- QUEST는 탐색 테이블 구간(`tGuess + [-range/2:grain:range/2]`) 바깥의 사전 확률을 `0`으로 두므로, `QuestUpdate`에서 범위 초과 경고가 뜨면 `range`를 더 넉넉하게 잡아야 합니다.
- Weibull 수식은 `QuestRecompute`에만 들어 있으므로 다른 심리측정 함수로 확장할 때는 `QuestCreate`와 `QuestRecompute`(필요 시 `QuestBetaAnalysis`)만 파생 수정하면 됩니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestRecompute](https://psychtoolbox.org/docs/QuestRecompute) · 확인: 2026-12-26 · 관련: [QuestCreate](QuestCreate.md), [QuestUpdate](QuestUpdate.md), [QuestQuantile](QuestQuantile.md), [QuestMean](QuestMean.md), [QuestBetaAnalysis](QuestBetaAnalysis.md)</sub>
