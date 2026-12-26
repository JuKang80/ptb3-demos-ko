# QuestTest — QuestDemo보다 정교한 Quest 시뮬레이션 테스트

- 원문: https://psychtoolbox.org/docs/QuestTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. PsychTests 목록 설명으로는 QuestDemo보다 더 정교한 Quest 시뮬레이션이에요. 단독 페이지 본문에는 QuestDemo.m 사본을 고쳐 Beau Watson을 위한 시뮬레이션을 하려고 만들었다고 적혀 있어요.

원문이 적는 시뮬레이션 조건은 이래요. 각 조건을 128회 반복하고, Quest는 LogWeibull 심리측정 함수를 가정해요. beta는 조건별로 {1.5, 2., 2.5, 3., 3.5, 4., 4.5, 5., 5.5} 중 하나이고, gamma는 0.03, delta는 .01이에요. 표본 범위는 {-30, 30} dB, 표본 간격은 0.5 dB예요. 사전분포는 항상 가우시안으로 표준편차 12 dB이고 추정값에 중심을 둬요. 초기 추정값은 평균 0, 표준편차 6 dB인 정규분포에서 뽑아요. Quest는 사후 밀도의 최빈값(mode)을 써요. 시뮬레이션 관찰자는 beta=3.5, gamma=.03, delta=.01인 LogWeibull 심리측정 함수를 가져요.

원문은 또 아래 다섯 줄을 주석 처리하거나 풀면 이 파일로 역치를 재는 QUEST 관련 절차 세 가지를 구현할 수 있다고 설명해요. QuestMode는 Watson & Pelli (1983)의 원래 알고리즘으로 각 시행과 최종 추정값이 사후 pdf의 최빈값(MODE)에 있어요. QuestMean은 King-Smith et al. (1994)의 개선된 알고리즘으로 각 시행과 최종 추정값이 사후 pdf의 평균(MEAN)에 있어요. QuestQuantile과 QuestMean 조합은 Pelli (1987)의 이상적 알고리즘으로 각 시행은 최적 분위수(QUANTILE)에, 최종 추정값은 사후 pdf의 평균에 있어요.

원문이 인용하는 문헌은 King-Smith, P. E., Grigsby, S. S., Vingrys, A. J., Benes, S. C., and Supowit, A. (1994), Vision Res, 34 (7), 885-912와 Pelli, D. G. (1987), Investigative Ophthalmology & Visual Science, 28 (Suppl), 366, 그리고 Watson, A. B. and Pelli, D. G. (1983), Percept Psychophys, 33 (2), 113-20이에요. 저작권 표기는 Copyright (c) 1996-1997 Denis G. Pelli이고, 이력에는 6/24/97에 dgp가 QuestDemo.m을 바탕으로 작성했다고 적혀 있어요.

원본 파일은 `Psychtoolbox/PsychTests/QuestTest.m`이에요.
