# MultiWindowLockStepTest — 다중 창 병렬 비동기 Flip 테스트

- 원문: https://psychtoolbox.org/docs/MultiWindowLockStepTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
MultiWindowLockStepTest([nrwins=2][, separateScreens=0])
```

여러 온스크린 창에서 병렬 비동기 창 Flip을 Psychtoolbox가 몇 개까지 감당하는지 테스트해요. `Screen('AsyncFlipBegin')`과 `Screen('AsyncFlipCheckEnd')`로 여러 열린 온스크린 창에서 독립적인 버퍼 스왑을 병렬로 스케줄링하는 비동기 Flip 스케줄링과 타임스탬핑을 시험해요.

- `nrwins` — 병렬로 구동할 온스크린 창 수예요. `[]`로 두면 창 2개를 써요. i번째 창은 비디오 주사 간격 i번째마다 한 번씩 Flip하는 목표 속도로 Flip해요. 모든 Flip의 타임스탬프를 모아 마지막에 창마다 마감 준수 정도를 그래프로 보여 줘요. 생략하면 창 두 개짜리 단순 테스트를 하는데, 한 창은 10초 뒤, 다른 창은 20초 뒤에 Flip해요.
- `separateScreens` — 0이 아닌 값이면 온스크린 창들을 같은 디스플레이 화면 0이 아니라 각각 별도 화면에 열어요.

한 화면과 다중 화면 사이에는 성능 차이가 클 수 있어요. 운영체제가 창이 서로 다른 디스플레이에 놓였는지에 따라 Flip 처리에 아주 다른 알고리즘과 방식을 쓰고, 운영체제마다 거동도 달라요.

원본 파일은 `Psychtoolbox/PsychTests/MultiWindowLockStepTest.m`이에요.

[역주] 원문은 "bufferswaps"로 붙여 적어요. buffer swaps의 표기예요.
