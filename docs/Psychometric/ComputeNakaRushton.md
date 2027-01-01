# ComputeNakaRushton — Naka-Rushton 대비 반응 함수 계산

> 📘 원문 번역본: [ComputeNakaRushton — 원문 충실 번역](../../docs-full-ko/Psychometric/ComputeNakaRushton.md)

대비(contrast) 벡터에 대해 Naka-Rushton 비선형 반응 함수를 계산합니다. `params` 벡터 길이(2, 3, 4)에 따라 세 가지 수식 형태를 자동으로 선택합니다.

## 자주 쓰는 예시

```matlab
% 3-매개변수 [Rmax, sigma, n] 형태로 대비-반응 곡선 계산
contrast = linspace(0, 1, 50);
response = ComputeNakaRushton([2.0, 0.25, 2.4], contrast);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `params` | 매개변수 벡터 — 길이 2: `[sigma, n]`, 길이 3: `[Rmax, sigma, n]`, 길이 4: `[Rmax, sigma, n, m]` | 생략 불가 |
| `contrast` | `0` 이상의 대비 값 벡터 또는 배열 | 생략 불가 |

반환값 `response`는 `contrast`와 같은 크기의 예측 반응 배열입니다.
- 길이 2: `contrast.^n ./ (contrast.^n + sigma.^n)`
- 길이 3: `Rmax * (contrast.^n ./ (contrast.^n + sigma.^n))`
- 길이 4: `Rmax * (contrast.^n ./ (contrast.^m + sigma.^m))`

## 주의할 점

- `params` 길이가 2, 3, 4가 아니거나 `contrast`에 음수가 하나라도 있으면 오류를 발생시킵니다.
- `sigma`, `n`, `m` 중 하나라도 음수이면 오류 대신 `contrast`와 같은 크기의 `-1` 배열을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/ComputeNakaRushton](https://psychtoolbox.org/docs/ComputeNakaRushton) · 확인: 2026-12-26 · 관련: [FitNakaRushton](FitNakaRushton.md)</sub>
