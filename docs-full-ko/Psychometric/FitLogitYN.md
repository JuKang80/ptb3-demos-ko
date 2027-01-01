# FitLogitYN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitLogitYN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitLogitYN — Yes-No 데이터에 로지스틱 함수 적합 및 50% 역치 계산](../../docs/Psychometric/FitLogitYN.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[a, b, thresh50] = FitLogitYN(inputs, nYes, nNo)
```

YN(Yes-No) 심리측정 데이터에 로지스틱 함수(logistic function)를 적합합니다. 로지스틱 매개변수와 50% 역치를 반환합니다.

로지스틱 방정식의 형태는 `pYes = 1/(1+10^-(a*inputs+b))`입니다.

로지스틱 함수는 본격적인 연구용으로 적합한 모델은 아니지만, 해석적(analytically)으로 빠르고 간편하게 적합할 수 있으며 다른 심리측정 함수 후보 모델들보다 학생들에게 설명하기 쉽습니다.

---

### 관련 항목 (See also)

`FitLogistic`, `FitWeibYN`, `FitCumNormYN`, `InvertLogistic`, `ComputeLogistic`

### 변경 이력 (History)

- `2/8/97 dhb`: 최초 작성.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitLogitYN.m`
