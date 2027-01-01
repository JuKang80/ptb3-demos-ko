# FitNakaRushton — 대비-반응 데이터에 Naka-Rushton 함수 적합

> 📘 원문 번역본: [FitNakaRushton — 원문 충실 번역](../../docs-full-ko/Psychometric/FitNakaRushton.md)

관측된 대비(`contrast`)와 반응(`response`) 데이터에 3-매개변수 Naka-Rushton 함수(`[Rmax, sigma, n]`)를 제약 최적화(`fmincon`)로 적합합니다.

## 자주 쓰는 예시

```matlab
% 초기값 생략 시 자동 추정으로 [Rmax, sigma, n] 적합
contrast = linspace(0, 1, 10);
response = ComputeNakaRushton([2, 0.5, 2.4], contrast);
[params, f] = FitNakaRushton(contrast, response);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `contrast` | 대비 값 벡터 (`0` 이상) | 생략 불가 |
| `response` | 각 대비 수준에서의 관측 반응 벡터 | 생략 불가 |
| `params0` | 최적화 초기 추정값 `[Rmax, sigma, n]` | `[max(response), mean(contrast), 2]` 자동 설정 |

반환값 `params`는 적합된 `[Rmax, sigma, n]` 벡터이며, `f`는 스케일된 RMSE 오차(`10000 * sqrt(mean((prediction - response).^2))`)입니다.

## 주의할 점

- 초기 추정값 `params0`가 실제 값과 많이 다르면 지역 최솟값(local minima)에 빠질 수 있습니다. 적합 곡선을 데이터와 겹쳐 그려 확인하고, 필요하면 `params0`를 여러 값으로 바꿔 시도합니다.
- 내부에서 `fmincon`을 호출하므로 MATLAB **Optimization Toolbox**가 필요합니다. 탐색 하한은 `[0, 0.001, 0.001]`, 상한은 `[1000, 100000, 100]`으로 고정되어 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/FitNakaRushton](https://psychtoolbox.org/docs/FitNakaRushton) · 확인: 2026-12-26 · 관련: [ComputeNakaRushton](ComputeNakaRushton.md)</sub>
