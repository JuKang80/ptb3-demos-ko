# RandLim — 지정 범위의 균등분포 실수 난수 배열 생성

> 📘 원문 번역본: [RandLim — 원문 충실 번역](../../docs-full-ko/PsychProbability/RandLim.md)

하한 `lower`와 상한 `upper` 사이의 균등분포에서 실수 의사난수를 추출해 `n`으로 지정한 크기의 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
itiSec = RandLim([1, 10], 0.5, 1.5);
jitterGrid = RandLim([3, 3], -10, 10);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 출력 배열 크기 벡터 (`rand(n)` 규칙: `[3]`은 `3x3`, `[1, 3]`은 `1x3`, `[17, 1, 3]`은 `17x1x3`) | 필수 |
| `lower` | 균등분포 하한 (스칼라 또는 `rand(n)`과 같은 크기의 배열) | 필수 |
| `upper` | 균등분포 상한 (스칼라 또는 `rand(n)`과 같은 크기의 배열) | 필수 |

## 주의할 점

- `n`에 `[3]`처럼 스칼라 1개만 넘기면 `rand`와 동일하게 `3 x 3` 정사각 행렬이 생성되므로 1차원 벡터가 필요하면 `[1, 3]`처럼 명시합니다.
- `lower`와 `upper`에 행렬을 전달할 때는 반드시 `rand(n)`과 크기가 일치해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/RandLim](https://psychtoolbox.org/docs/RandLim) · 확인: 2026-12-26 · 관련: [RandSel](RandSel.md), [Randi](Randi.md)</sub>
