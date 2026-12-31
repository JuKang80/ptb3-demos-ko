# NormalDraw — 단변량 정규분포 난수 표본 추출

> 📘 원문 번역본: [NormalDraw — 원문 충실 번역](../../docs-full-ko/PsychProbability/NormalDraw.md)

평균 `u`와 분산 `var`를 갖는 단변량 정규분포 `N(u, var)`에서 `ndraws`개의 난수 표본을 생성해 열 벡터로 반환합니다.

## 자주 쓰는 예시

```matlab
samples = NormalDraw(100, 0, 1);
rtSamples = NormalDraw(50, 500, 2500);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ndraws` | 생성할 정규분포 표본 개수 | 필수 |
| `u` | 정규분포의 평균 | 필수 |
| `var` | 정규분포의 분산 (표준편차가 아님) | 필수 |

## 주의할 점

- 세 번째 인자 `var`는 표준편차가 아니라 **분산(variance)**입니다(예: 표준편차가 50이면 `50^2 = 2500`을 전달).
- 다변량 정규분포 표본이 필요하면 `MultiNormalDraw`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NormalDraw](https://psychtoolbox.org/docs/NormalDraw) · 확인: 2026-12-26 · 관련: [MultiNormalDraw](MultiNormalDraw.md), [NormalPDF](NormalPDF.md), [NormalCumulative](NormalCumulative.md)</sub>
