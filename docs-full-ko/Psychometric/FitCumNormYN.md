# FitCumNormYN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitCumNormYN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitCumNormYN — Yes-No 데이터에 누적 정규 심리측정 함수 적합](../../docs/Psychometric/FitCumNormYN.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[uEst, varEst] = FitCumNormYN(inputs, nYes, nNo)
```

전달된 Yes-No 데이터에 누적 정규(cumulative normal) 함수를 적합합니다. Optimization Toolbox가 필요합니다.

### 입력 (INPUTS)

- `inputs`: 입력 수준(input levels)
- `nYes`: 해당 입력 수준에서의 "예(yes)" 응답 수
- `nNo`: 해당 입력 수준에서의 "아니오(no)" 응답 수

### 출력 (OUTPUTS)

- `uEst`
- `varEst`

---

### 관련 항목 (See also)

`FitWeibTAFC`, `FitFitWeibYN`, `FitWeibAlphTAFC`, `FitLogitYN`

### 변경 이력 (History)

- `9/22/93 jms`: `FitWeibullYN`으로부터 생성.
- `2/8/97 dhb`: 정리 및 일부 주석 추가. Optimization Toolbox 존재 여부 확인 추가.
- `10/4/00 dhb`: Keith Schneider의 제안에 따라 버그 수정. `uInitial = 0`인 경우가 제대로 처리되지 않던 문제와 분산 탐색 한계가 평균을 기준으로 설정되던 문제 수정.
- `3/4/05 dhb`: Optimization Toolbox 버전에 따른 조건 분기 추가.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitCumNormYN.m`
