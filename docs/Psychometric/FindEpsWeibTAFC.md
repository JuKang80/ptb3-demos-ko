# FindEpsWeibTAFC — TAFC Weibull 목표 정답률의 QUEST epsilon 계산

> 📘 원문 번역본: [FindEpsWeibTAFC — 원문 충실 번역](../../docs-full-ko/Psychometric/FindEpsWeibTAFC.md)

2AFC(TAFC) Weibull 심리측정 함수(`gamma = 0.5`, `delta = 0`)에서 특정 정답률 `pCorrect`에 해당하는 로그 오프셋 `epsilon`을 계산합니다. 주로 QUEST 적응 계단법과 함께 사용합니다.

## 자주 쓰는 예시

```matlab
% 기울기 beta = 3.5일 때 82% 정답률에 해당하는 epsilon 계산
epsilon = FindEpsWeibTAFC(0.82, 3.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pCorrect` | 목표 정답 확률 (`0.5 < pCorrect <= 1.0`) | 생략 불가 |
| `beta` | Weibull 기울기 매개변수 | 생략 불가 |

반환값 `epsilon`은 `(1 / beta) * log10(-log((1 - pCorrect) / 0.5))`로 계산한 상용로그 단위 오프셋입니다.

## 주의할 점

- 우연 수준 `gamma = 0.5`, 실수율 `delta = 0`인 Weibull 모델로 고정되어 있습니다. `gamma`나 `delta`를 달리 설정해야 하면 `Quest` 도구 상자(`QuestCreate`, `QuestP`)를 사용합니다.
- `pCorrect == 1`이 들어오면 로그 발산을 막기 위해 내부에서 `1 - 1e-15`로 치환해 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/FindEpsWeibTAFC](https://psychtoolbox.org/docs/FindEpsWeibTAFC) · 확인: 2026-12-26 · 관련: [ComputeWeibTAFC](ComputeWeibTAFC.md), [FindThreshWeibTAFC](FindThreshWeibTAFC.md), [QuestCreate](../Quest/QuestCreate.md), [QuestP](../Quest/QuestP.md)</sub>
