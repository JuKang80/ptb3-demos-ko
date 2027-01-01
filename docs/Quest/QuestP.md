# QuestP — 상대 강도에서의 심리측정 함수 정답 확률 계산

> 📘 원문 번역본: [QuestP — 원문 충실 번역](../../docs-full-ko/Quest/QuestP.md)

역치가 `0`에 있다고 가정할 때 상대 자극 강도 `x`에서 관찰자가 정답(또는 "예") 반응을 보일 확률을 반환합니다.

## 자주 쓰는 예시

```matlab
relativeIntensity = 0.2;
pCorrect = QuestP(q, relativeIntensity);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 심리측정 함수 정보가 저장된 QUEST 구조체 | 필수 |
| `x` | 역치(`0`)를 기준으로 한 상대 자극 강도 | 필수 |

## 주의할 점

- 입력 `x`는 절대 자극 강도가 아니라 추정 역치와의 차이(`intensity - threshold`)인 상대 강도로 전달해야 합니다.
- `QuestTrials`로 집계한 관측 정답률과 `QuestP`의 모델 예측값을 비교해 심리측정 함수 적합 상태를 확인할 때 주로 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestP](https://psychtoolbox.org/docs/QuestP) · 확인: 2026-12-26 · 관련: [QuestPdf](QuestPdf.md), [QuestTrials](QuestTrials.md), [QuestCreate](QuestCreate.md)</sub>
