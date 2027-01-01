# ComputeOptimalBeta — Yes-No 과제의 최적 의사결정 기준(β) 계산

> 📘 원문 번역본: [ComputeOptimalBeta — 원문 충실 번역](../../docs-full-ko/Psychometric/ComputeOptimalBeta.md)

신호탐지이론(SDT) Yes-No 실험에서 사전 확률과 보상·비용 행렬에 따라 기댓값을 최대화하는 최적 우도비 기준 `beta`를 계산합니다.

## 자주 쓰는 예시

```matlab
% 신호·잡음 사전 확률이 0.5씩이고 오경보 비용이 더 큰 경우
beta = ComputeOptimalBeta(0.5, 0.5, 1, 2, 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ps` | 신호(signal) 제시 사전 확률 | 생략 불가 |
| `pn` | 잡음(noise) 제시 사전 확률 | 생략 불가 |
| `Vh` | 적중(Hit) 보상 크기 | 생략 불가 |
| `Vfa` | 오경보(False Alarm) 비용(양수 크기) | 생략 불가 |
| `Vm` | 누락(Miss) 비용(양수 크기) | 생략 불가 |
| `Vcr` | 정확 기각(Correct Rejection) 보상 크기 | 생략 불가 |

반환값 `beta`는 `(pn / ps) * (Vcr + Vfa) / (Vh + Vm)`으로 계산한 최적 결정 기준입니다.

## 주의할 점

- 수식에서 `Vfa`와 `Vm`을 각각 `Vcr`, `Vh`에 더하므로, 오경보·누락 비용은 음수가 아니라 **양수 크기**로 전달해야 합니다.
- `ps == 0`이거나 `Vh + Vm == 0`이면 `Inf` 또는 `NaN`이 발생합니다.

---
<sub>출처: [psychtoolbox.org/docs/ComputeOptimalBeta](https://psychtoolbox.org/docs/ComputeOptimalBeta) · 확인: 2026-12-26 · 관련: [NormLikelyRatio](NormLikelyRatio.md), [NormLogLikelyRatio](NormLogLikelyRatio.md), [NormalROC](NormalROC.md)</sub>
