# ComputeWeibYN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ComputeWeibYN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ComputeWeibYN — Yes-No Weibull 심리측정 함수 값 계산](../../docs/Psychometric/ComputeWeibYN.md)

---

##### > Psychtoolbox > Psychometric

```matlab
pyes = ComputeWeibYN(x, alpha, beta)
```

Yes-No Weibull 심리측정 함수의 값을 계산합니다. `x`가 행렬이고 매개변수가 스칼라이면 행렬 전체에 동일한 심리측정 함수가 적용됩니다. `x`가 행렬이고 매개변수가 벡터이면 각 매개변수가 서로 다른 열에 각각 적용됩니다.

```matlab
pyes = ( 1.0 - exp( - (x./alpha).^beta ) )
```

---

### 변경 이력 (History)

- `9/15/93 jms`: 매개변수 벡터 유무에 따른 행렬 입력을 처리하기 위한 특수 분기 추가.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/ComputeWeibYN.m`
