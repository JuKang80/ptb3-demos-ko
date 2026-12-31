# ChiSqrCumulative — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ChiSqrCumulative
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ChiSqrCumulative — 카이제곱 누적분포함수(CDF) 계산](../../docs/PsychProbability/ChiSqrCumulative.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
prob = ChiSqrCumulative(X2, v)
```

카이제곱(chi-squared) 확률 함수를 계산합니다. `ChiSqrCumulative(X2, v)`는 자유도가 `v`일 때 `X2` 이하의 카이제곱 값을 관측할 확률 `P(X2|v)`를 반환합니다. 이는 단위 분산(unit-variance)을 갖는 정규분포 확률변수 `v`개의 제곱합이 `X2` 이하일 확률입니다. `X2`와 `v`는 크기가 같은 행렬이거나, 둘 중 하나가 스칼라일 수 있습니다.

예를 들어 `ChiSqrCumulative(5.99, 2)`는 `0.9500`을 반환하며, 이는 자유도 2에서의 95% 신뢰 경계를 검증해 줍니다. 이 값은 Abramowitz & Stegun 표 26.8 등에서도 교차 검증됩니다.

### 참고 문헌 (References)

- Press et al., *Numerical Recipes*, Cambridge, 1986.
- Abramowitz & Stegun, *Handbook of Mathematical Functions*, Dover, 1972.

### 원저자 및 구현 메모

- Peter R. Shaw, Woods Hole Oceanographic Institution, Woods Hole, MA 02543 (`(508) 457-2000 ext. 2473`, `pshaw@aqua.whoi.edu`), March, 1990.
- Press et al. (*Numerical Recipes*) 식 (6.2.17)에 제시된 불완전 감마 함수(Incomplete Gamma function)를 사용하여 계산합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/ChiSqrCumulative.m`
