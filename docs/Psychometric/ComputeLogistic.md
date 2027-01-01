# ComputeLogistic — 로지스틱 심리측정 함수 값 계산

> 📘 원문 번역본: [ComputeLogistic — 원문 충실 번역](../../docs-full-ko/Psychometric/ComputeLogistic.md)

입력 자극 수준 `x`와 매개변수 `a`, `b`로 밑이 10인 로지스틱 함수 `y = 1 / (1 + 10^-(a*x + b))` 값을 계산합니다.

## 자주 쓰는 예시

```matlab
% 자극 강도 벡터에 대한 로지스틱 반응 확률 계산
x = linspace(-2, 2, 100);
y = ComputeLogistic(x, 1.5, -0.3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x` | 입력 자극 수준(스칼라, 벡터 또는 행렬) | 생략 불가 |
| `a` | 로지스틱 곡선의 기울기 매개변수 | 생략 불가 |
| `b` | 로지스틱 곡선의 절편(위치 이동) 매개변수 | 생략 불가 |

반환값 `y`는 `x`와 같은 크기의 `0`~`1` 범위 확률 배열입니다.

## 주의할 점

- 자연상수 `e`가 아니라 **밑이 10인 지수**(`10^-(a*x + b)`)를 사용합니다. 표준 자연로그 로지스틱 모델과 매개변수 스케일이 다릅니다.
- 역함수 계산은 `InvertLogistic`, 데이터 적합은 `FitLogistic` 또는 `FitLogitYN`을 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ComputeLogistic](https://psychtoolbox.org/docs/ComputeLogistic) · 확인: 2026-12-26 · 관련: [FitLogistic](FitLogistic.md), [InvertLogistic](InvertLogistic.md), [FitLogitYN](FitLogitYN.md)</sub>
