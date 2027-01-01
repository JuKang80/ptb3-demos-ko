# InvertLogistic — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/InvertLogistic
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [InvertLogistic — 로지스틱 함수의 역함수(자극 수준) 계산](../../docs/Psychometric/InvertLogistic.md)

---

##### > Psychtoolbox > Psychometric

```matlab
x = InvertLogistic(y, a, b);
```

로지스틱 방정식(logistic equation)의 역함수를 계산합니다.

로지스틱 방정식의 형태는 `y = 1/(1+10^-(ax+b))`입니다.

---

### 관련 항목 (See also)

`ComputeLogistic`, `FitLogistic`, `FitLogitYN`

### 변경 이력 (History)

- `2/15/95 dhb`: 최초 작성.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/InvertLogistic.m`
