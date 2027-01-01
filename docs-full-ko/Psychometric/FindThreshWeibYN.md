# FindThreshWeibYN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FindThreshWeibYN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FindThreshWeibYN — Yes-No Weibull 함수에서 역치 계산](../../docs/Psychometric/FindThreshWeibYN.md)

---

##### > Psychtoolbox > Psychometric

```matlab
threshold = FindThreshWeibYN(pcorrect, alpha, beta)
```

주어진 `pcorrect`, `alpha`, `beta`에 대해 Weibull 함수를 역산하여 역치(threshold)를 구합니다. 이 함수는 `ComputeWeibullYN()`의 역함수 역할을 합니다.

```matlab
threshold = alpha * pow( -1.0*log(1.0-pyes) , 1.0/beta );
```

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FindThreshWeibYN.m`
