# FitWeibAlphTAFC — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitWeibAlphTAFC
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitWeibAlphTAFC — 기울기(beta) 고정 TAFC Weibull 함수 적합](../../docs/Psychometric/FitWeibAlphTAFC.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[alpha, beta, thresh92] = FitWeibAlphTAFC(inputs, nCorrect, nError, alpha0, beta0)
```

심리측정 데이터에 Weibull 함수를 최대우도법(maximum likelihood)으로 적합하며, 전달된 `beta`를 고정한 상태에서 `alpha`에 대해서만 탐색합니다.

Optimization Toolbox가 필요합니다.

### 입력 (INPUTS)

- `inputs`: 입력 수준(input levels)을 담고 있는 배열
- `nCorrect`: 해당 입력 수준에서의 "예(yes)" 응답 수
- `nError`: 해당 입력 수준에서의 "아니오(no)" 응답 수
- `alpha0`: `alpha`의 초기 추정치. 비워 두면 기본값 `[1]` 사용
- `beta0`: `beta` 값

### 출력 (OUTPUTS)

- `alpha`: Weibull `alpha` 매개변수
- `beta`: Weibull `beta` 매개변수
- `thresh92`: 92% 정답률 역치

---

### 관련 항목 (See also)

`FitWeibTAFC`, `FitFitWeibYN`, `FitCumNormYN`, `FitLogitYN`

### 변경 이력 (History)

- `8/25/94 dhb, ccc`: 주석 정리, 92% 정답 역치 반환.
- `2/8/97 dhb`: Optimization Toolbox 확인 추가.
- `4/26/97 dhb`: `threshold`를 `thresh92`로 변경.
- `4/18/02 dhb`: 정의되지 않은 변수 `levels` 참조 수정. Optimization Toolbox 호출 시 경고 억제.
- `3/5/05 dhb`: Optimization Toolbox 버전 2 대응 업데이트.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitWeibAlphTAFC.m`
