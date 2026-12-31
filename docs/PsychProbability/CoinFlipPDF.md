# CoinFlipPDF — 베르누이 분포(동전 던지기) 확률 계산

> 📘 원문 번역본: [CoinFlipPDF — 원문 충실 번역](../../docs-full-ko/PsychProbability/CoinFlipPDF.md)

앞면(`1`)이 나올 확률이 `p`인 동전 던지기(`CoinFlip`, 베르누이 분포)에서 결과 `x`가 관측될 확률을 계산해 반환합니다.

## 자주 쓰는 예시

```matlab
prob = CoinFlipPDF(1, 0.7);
probs = CoinFlipPDF([0, 1, 1, 0], 0.3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 확률을 평가할 베르누이 결과값 (스칼라 또는 벡터) | 필수 |
| `p` | 앞면(`1`)이 나올 확률 | 필수 |

## 주의할 점

- `x`에 벡터를 전달하면 각 원소에 대응하는 베르누이 확률을 담은 벡터를 반환합니다.
- 확률 계산이 아니라 실제 `0`/`1` 난수 표본을 생성하려면 `CoinFlip`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CoinFlipPDF](https://psychtoolbox.org/docs/CoinFlipPDF) · 확인: 2026-12-26 · 관련: [CoinFlip](CoinFlip.md)</sub>
