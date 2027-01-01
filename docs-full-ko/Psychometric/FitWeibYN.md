# FitWeibYN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitWeibYN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitWeibYN — Yes-No 데이터에 Weibull 심리측정 함수 최대우도 적합](../../docs/Psychometric/FitWeibYN.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[alpha, beta, thresh50] = FitWeibYN(inputs, nYes, nNo, [alpha0], [beta0], [numFunCalls])
```

전달된 Yes-No 데이터에 Weibull 함수를 적합합니다.

Optimization Toolbox가 필요합니다. 아직 Octave에서는 동작하지 않습니다.

### 입력 (INPUTS)

- `inputs`: 입력 수준(input levels)
- `nYes`: 해당 입력 수준에서의 "예(yes)" 응답 수
- `nNo`: 해당 입력 수준에서의 "아니오(no)" 응답 수
- `alpha0`: `alpha`의 초기 추정치 (선택)
- `beta0`: `beta`의 초기 추정치 (선택)

### 출력 (OUTPUTS)

- `alpha`
- `beta`
- `thresh50`: 50% 역치

---

### 관련 항목 (See also)

`FitWeibTAFC`, `FitFitWeibAlphTAFC`, `FitCumNormYN`, `FitLogitYN`

### 변경 이력 (History)

- `9/15/93 jms`: 더 나은 초기값을 얻기 위한 사전 적합(pre-fit) 추가. 상위 호출에서 출력을 비활성화할 수 있도록 `options`를 매개변수로 변경.
- `9/23/93 jms`: 선형 사전 적합의 기울기를 검사하여 적합의 상한과 하한을 설정.
- `2/5/97 dhb`: TAFC 버전과 구조를 맞추도록 재작성하되 기울기 검사는 유지. Optimization Toolbox 존재 여부 확인 추가.
- `4/18/00 mpr`: 허용되는 함수 호출 횟수를 설정하는 옵션 추가.
- `10/13/00 dhb`: `alpha`의 초기 추정치 개선. 이 필요성을 지적해 준 Duje Tadin에게 감사함.
- `3/5/05 dhb`: Optimization Toolbox 버전 2 대응 업데이트.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitWeibYN.m`
