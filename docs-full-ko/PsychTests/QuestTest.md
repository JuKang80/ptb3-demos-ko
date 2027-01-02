# QuestTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestTest — QUEST 적응형 역치 추정 시뮬레이션 테스트](../../docs/PsychTests/QuestTest.md)

---

##### > Psychtoolbox > PsychTests

`QuestTest.m`

Beau Watson을 위한 시뮬레이션을 수행하기 위해 `QuestDemo.m`의 사본을 수정하여 작성되었습니다.

각 조건당 128회 반복합니다.

Quest는 다음 매개변수를 가진 LogWeibull 정신물리 함수(psychometric function)를 가정합니다.
- `beta = {1.5, 2., 2.5, 3., 3.5, 4., 4.5, 5., 5.5}` (각각 별도의 조건)
- `gamma = 0.03`
- `delta = .01`
- 샘플 범위 = `{-30, 30}` dB
- 샘플 단계 크기 = `0.5` dB

사전 분포(prior)는 항상 추정치(guess)를 중심으로 하는 표준편차 `sd = 12` dB의 가우시안 분포입니다. 초기 추정치는 평균 `0`, 표준편차 `sd = 6` dB의 정규 분포에서 추출합니다. Quest는 사후 밀도(posterior density)의 최빈값(mode)을 사용합니다.

시뮬레이션된 관찰자는 `{beta=3.5, gamma=.03, delta=.01}` 매개변수를 가진 LogWeibull 정신물리 함수를 따릅니다.

아래 코드에서 다섯 줄의 주석을 해제하거나 처리함으로써, 이 파일을 사용해 역치를 측정하는 세 가지 QUEST 관련 절차를 구현할 수 있습니다.

- `QuestMode`: Watson & Pelli (1983)의 원래 알고리즘으로, 매 시행과 최종 추정치 모두 사후 확률밀도함수(posterior pdf)의 최빈값(MODE)을 사용합니다.
- `QuestMean`: King-Smith 등(1994)의 개선된 알고리즘으로, 매 시행과 최종 추정치 모두 사후 확률밀도함수의 평균(MEAN)을 사용합니다.
- `QuestQuantile & QuestMean`: Pelli (1987)의 이상적인 알고리즘으로, 매 시행은 최적 분위수(QUANTILE)에서 수행하고 최종 추정치는 사후 확률밀도함수의 평균(MEAN)을 사용합니다.

### 참고 문헌

- King-Smith, P. E., Grigsby, S. S., Vingrys, A. J., Benes, S. C., and Supowit, A. (1994) Efficient and unbiased modifications of the QUEST threshold method: theory, simulations, experimental evaluation and practical implementation. *Vision Res*, 34 (7), 885-912.
- Pelli, D. G. (1987) The ideal psychometric procedure. *Investigative Ophthalmology & Visual Science*, 28 (Suppl), 366.
- Watson, A. B. and Pelli, D. G. (1983) QUEST: a Bayesian adaptive psychometric method. *Percept Psychophys*, 33 (2), 113-20.

Copyright (c) 1996-1997 Denis G. Pelli

- `6/24/97 dgp`: `QuestDemo.m`을 기반으로 작성.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/QuestTest.m`
