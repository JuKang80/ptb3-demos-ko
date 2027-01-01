# SimWeibTAFCObs — TAFC Weibull 가상 관찰자 응답 시뮬레이션

> 📘 원문 번역본: [SimWeibTAFCObs — 원문 충실 번역](../../docs-full-ko/Psychometric/SimWeibTAFCObs.md)

주어진 `alpha`, `beta`를 가진 2AFC(TAFC) Weibull 심리측정 함수에 따라 로그 자극 강도 `log10Intensity`에서의 확률적 정답(`1`) 또는 오답(`0`) 응답을 1회 시뮬레이션합니다.

## 자주 쓰는 예시

```matlab
% 자극 강도 0.25(log10 = -0.602)에서 가상 관찰자 1시행 응답 생성
response = SimWeibTAFCObs(log10(0.25), 0.3, 3.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `log10Intensity` | 상용로그(`log10`) 단위의 자극 강도 | 생략 불가 |
| `alpha` | 선형 단위의 Weibull 척도 매개변수 | 생략 불가 |
| `beta` | Weibull 기울기 매개변수 | 생략 불가 |

반환값 `response`는 `0`(오답) 또는 `1`(정답)입니다.

## 주의할 점

- 첫 번째 인자 `log10Intensity`는 **상용로그(`log10`) 단위**이지만 두 번째 인자 `alpha`는 **선형 단위**입니다. 내부에서 `ComputeWeibTAFC(10.^log10Intensity, alpha, beta)`로 정답 확률을 구한 뒤 `CoinFlip(1, probCorr)`로 응답을 뽑습니다.
- QUEST 적응 계단법의 시뮬레이션에는 `QuestSimulate`도 함께 활용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/SimWeibTAFCObs](https://psychtoolbox.org/docs/SimWeibTAFCObs) · 확인: 2026-12-26 · 관련: [ComputeWeibTAFC](ComputeWeibTAFC.md), [CoinFlip](../PsychProbability/CoinFlip.md), [QuestSimulate](../Quest/QuestSimulate.md)</sub>
