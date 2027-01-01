# NormLogLikelyRatio — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NormLogLikelyRatio
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NormLogLikelyRatio — 두 정규분포의 로그 우도비 log(l(x)) 계산](../../docs/Psychometric/NormLogLikelyRatio.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[loglikelyr,loglikelys,loglikelyn] = ...
  NormLogLikelyRatio(x,un,varn,us,vars)
```

단변량(univariate) 정규분포를 따르는 신호(signal) 분포와 잡음(noise) 분포에 대해 우도비(likelihood ratio) `l(x)`의 로그값을 계산합니다.

---

### 변경 이력 (History)

- `xx/xx/xx dhb`: 최초 작성.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/NormLogLikelyRatio.m`
