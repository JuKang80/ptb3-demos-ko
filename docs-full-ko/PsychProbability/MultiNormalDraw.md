# MultiNormalDraw — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiNormalDraw
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiNormalDraw — 다변량 정규분포 표본 추출](../../docs/PsychProbability/MultiNormalDraw.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
x = MultiNormalDraw(n, u, K)
```

평균이 `u`이고 공분산 행렬(covariance matrix)이 `K`인 다변량 정규분포(multivariate normal distribution)에서 표본 `n`개를 추출합니다. 각 표본은 총 `n`개의 열을 가진 `y`의 개별 열에 저장됩니다.

이 루틴은 `N(0, I)` 다변량 정규분포 표본에 적절한 선형 변환(linear transformation)을 적용하여 동작합니다. 이 변환은 `K = C'C`일 때 `y = C'x + u`로 주어집니다. 일반적으로 분포 `y = Cx`의 공분산은 `Ky = C Kx C'`로 주어지므로, 여기서는 `Kx = I`가 되어 `Ky = C'C = K`가 성립합니다.

`K = 0`은 특수한 경우(special case)로 별도 처리합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/MultiNormalDraw.m`
