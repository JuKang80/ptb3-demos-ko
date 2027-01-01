# FitLogistic — 로짓 변환 회귀로 로지스틱 함수 적합

> 📘 원문 번역본: [FitLogistic — 원문 충실 번역](../../docs-full-ko/Psychometric/FitLogistic.md)

데이터 쌍 `(x, y)`를 로짓 좌표 `log10((1 - y) ./ y)`로 선형 변환한 뒤 최소제곱 회귀로 로지스틱 함수 `y = 1 / (1 + 10^-(a*x + b))`의 매개변수 `a`, `b`를 빠르게 추정합니다.

## 자주 쓰는 예시

```matlab
% 열 벡터 데이터에 밑이 10인 로지스틱 함수 적합
x = [0.1; 0.2; 0.3; 0.4; 0.5];
y = [0.10; 0.25; 0.55; 0.80; 0.95];
[a, b] = FitLogistic(x, y);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 입력 자극 수준 열 벡터 | 생략 불가 |
| `y` | 각 입력 수준에서의 관측 확률(`0`~`1`) 열 벡터 | 생략 불가 |

반환값 `[a, b]`는 `y = 1 / (1 + 10^-(a*x + b))`의 기울기 `a`와 절편 `b`입니다.

## 주의할 점

- 내부에서 `[x ones(size(x))] \ regresY` 회귀를 수행하므로 `x`와 `y`는 **열 벡터**로 전달해야 합니다.
- `y == 0`은 `0.001`, `y == 1`은 `0.999`로 자동 치환해 로그 발산을 피합니다. 최대우도(MLE) 방식이 아니라 근사 회귀이므로 정밀한 심리측정 분석에는 `FitCumNormYN`이나 `FitWeibYN` 사용을 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/FitLogistic](https://psychtoolbox.org/docs/FitLogistic) · 확인: 2026-12-26 · 관련: [ComputeLogistic](ComputeLogistic.md), [InvertLogistic](InvertLogistic.md), [FitLogitYN](FitLogitYN.md), [FitWeibTAFC](FitWeibTAFC.md), [FitWeibYN](FitWeibYN.md)</sub>
