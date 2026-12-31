# CoinFlip — 베르누이 분포(0/1) 동전 던지기 난수 생성

> 📘 원문 번역본: [CoinFlip — 원문 충실 번역](../../docs-full-ko/PsychProbability/CoinFlip.md)

`1`이 나올 확률이 `p`인 동전 던지기(베르누이 분포) 통계에 따라 `0`과 `1`로 이루어진 난수 목록을 `ndraws`개 생성합니다.

## 자주 쓰는 예시

```matlab
flips = CoinFlip(10, 0.5);
targetTrials = CoinFlip(100, 0.25);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ndraws` | 생성할 동전 던지기(베르누이 시행) 횟수 | 필수 |
| `p` | 각 시행에서 `1`이 나올 확률 | 필수 |

## 주의할 점

- 각 시행은 독립적인 베르누이 시행으로 추출되므로, 시행 수가 작으면 실제 `1`의 비율이 `p`와 정확히 일치하지 않을 수 있습니다.
- 조건별 시행 수를 정확히 균형 배정하려면 `BalanceTrials`나 `BalanceFactors`를, 결과값의 확률을 구하려면 `CoinFlipPDF`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CoinFlip](https://psychtoolbox.org/docs/CoinFlip) · 확인: 2026-12-26 · 관련: [CoinFlipPDF](CoinFlipPDF.md), [BalanceTrials](BalanceTrials.md)</sub>
