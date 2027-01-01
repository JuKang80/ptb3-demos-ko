# FitLogistic — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitLogistic
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitLogistic — 로짓 변환 회귀로 로지스틱 함수 적합](../../docs/Psychometric/FitLogistic.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[a, b] = FitLogistic(x, y)
```

데이터 쌍 `x`, `y`에 로지스틱 함수(logistic function)를 적합합니다.

로지스틱 방정식의 형태는 `y = 1/(1+10^-(ax+b))`입니다. 여기서 사용하는 방법은 변환된 좌표계에서 회귀(regression)를 수행하는 방식입니다. 심리측정 데이터에 대해 탐색(search)으로 최대우도(maximum likelihood) 함수를 구할 수도 있지만, 그렇게 할 계획이라면 누적 정규(cumulative normal) 또는 Weibull 함수를 적합하는 편이 더 적합합니다.

---

### 관련 항목 (See also)

`ComputeLogistic`, `InvertLogistic`, `FitLogitYN`, `FitWeibTAFC`, `FitWeibYN`, `FitAlphaWeibTAFC`

### 변경 이력 (History)

- `2/15/95 dhb`: 최초 작성.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitLogistic.m`
