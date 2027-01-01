# SimWeibTAFCObs — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimWeibTAFCObs
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimWeibTAFCObs — TAFC Weibull 가상 관찰자 응답 시뮬레이션](../../docs/Psychometric/SimWeibTAFCObs.md)

---

##### > Psychtoolbox > Psychometric

```matlab
response = SimWeibTAFCObs(log10Intensity,alpha,beta)
```

주어진 `alpha`와 `beta`를 가진 Weibull 심리측정 함수에 따라 응답 `0` 또는 `1`을 반환합니다. `0`은 오답(incorrect), `1`은 정답(correct)을 의미합니다.

---

### 변경 이력 (History)

- `8/19/94 dhb, ccc`: 최초 작성.
- `8/25/94 dhb, ccc`: 이름 변경.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/SimWeibTAFCObs.m`
