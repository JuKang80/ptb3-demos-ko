# FindThreshWeibYN — Yes-No Weibull 함수에서 역치 계산

> 📘 원문 번역본: [FindThreshWeibYN — 원문 충실 번역](../../docs-full-ko/Psychometric/FindThreshWeibYN.md)

Yes-No Weibull 심리측정 함수(`ComputeWeibYN`)를 역으로 풀어 지정한 "예(Yes)" 반응 확률에 해당하는 자극 역치를 계산합니다.

## 자주 쓰는 예시

```matlab
% alpha = 0.3, beta = 3.0 모델에서 50% Yes 반응 역치 계산
thresh50 = FindThreshWeibYN(0.5, 0.3, 3.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pyes` | 목표 Yes 반응 확률 (`0 <= pyes < 1`, 문서 표기 `pcorrect`) | 생략 불가 |
| `alpha` | Weibull 척도 매개변수 | 생략 불가 |
| `beta` | Weibull 기울기 매개변수 | 생략 불가 |

반환값 `threshold`는 `alpha .* (-log(1 - pyes)).^(1 ./ beta)`로 계산한 역치 강도입니다.

## 주의할 점

- `pyes`가 `0` 이상 `1` 미만 범위를 벗어나도 오류를 던지지 않으므로, 호출 전에 `0 <= pyes < 1`인지 직접 확인합니다.
- 2AFC(우연 수준 0.5) 과제에는 `FindThreshWeibTAFC`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/FindThreshWeibYN](https://psychtoolbox.org/docs/FindThreshWeibYN) · 확인: 2026-12-26 · 관련: [ComputeWeibYN](ComputeWeibYN.md), [FitWeibYN](FitWeibYN.md), [FindThreshWeibTAFC](FindThreshWeibTAFC.md)</sub>
