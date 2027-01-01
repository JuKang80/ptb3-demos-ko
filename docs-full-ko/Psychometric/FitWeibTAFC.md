# FitWeibTAFC — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitWeibTAFC
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitWeibTAFC — TAFC 데이터에 Weibull 심리측정 함수 최대우도 적합](../../docs/Psychometric/FitWeibTAFC.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[alpha, beta, thresh92] = FitWeibTAFC(inputs, nCorrect, nError, [alpha0], [beta0])
```

TAFC 심리측정 데이터에 Weibull 함수를 최대우도법(maximum likelihood)으로 적합합니다.

Optimization Toolbox가 필요합니다. 아직 Octave에서는 동작하지 않습니다.

### 입력 (INPUTS)

- `inputs`: 입력 수준(input levels)을 담고 있는 배열
- `nCorrect`: 해당 입력 수준에서의 "예(yes)" 응답 수
- `nError`: 해당 입력 수준에서의 "아니오(no)" 응답 수
- `alpha0`: `alpha`의 초기 추정치 (선택)
- `beta0`: `beta`의 초기 추정치 (선택)

### 출력 (OUTPUTS)

- `alpha`: Weibull `alpha` 매개변수
- `beta`: Weibull `beta` 매개변수
- `thresh92`: 92% 정답률 역치

---

### 관련 항목 (See also)

`FitWeibAlphTAFC`, `FitWeibYN`, `FitCumNormYN`, `FitLogitYN`

### 변경 이력 (History)

- `8/25/94 dhb, ccc`: 주석 정리, 92% 정답 역치 반환.
- `2/5/97 dhb`: `fminu` 사용 불가 여부 확인 추가. 기울기 검사(slope test) 추가.
- `4/26/97 dhb`: 역치 대입 버그 수정.
- `10/13/00 dhb`: `alpha`의 초기 추정치 개선. 이 필요성을 지적해 준 Duje Tadin에게 감사함.
- `4/18/02 dhb`: Optimization Toolbox 호출 시 경고 억제.
- `3/5/05 dhb`: Optimization Toolbox 버전 2 대응 업데이트.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitWeibTAFC.m`
