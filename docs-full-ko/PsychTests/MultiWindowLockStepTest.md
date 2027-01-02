# MultiWindowLockStepTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiWindowLockStepTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiWindowLockStepTest — 다중 창 병렬 비동기 Flip 테스트](../../docs/PsychTests/MultiWindowLockStepTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
MultiWindowLockStepTest([nrwins=2][, separateScreens=0]);
```

Psychtoolbox가 여러 개의 화면 창(onscreen window)에서 병렬 비동기 창 `Flip`을 처리할 수 있는지, 그리고 몇 개까지 처리할 수 있는지 테스트합니다.

이 테스트는 여러 열린 화면 창에서 여러 개의 독립적인 버퍼 스왑을 병렬로 예약하기 위한 비동기 `Flip` 예약 및 타임스탬핑 기능, 즉 `Screen('AsyncFlipBegin');` 및 `Screen('AsyncFlipCheckEnd');` 함수를 점검합니다.

`'nrwins'`는 병렬로 구동할 화면 창의 개수를 선택합니다. `[]`로 설정하면 2개의 창이 사용됩니다. `i`번째 창은 매 `i`번째 비디오 리프레시 간격마다 한 번 `Flip`하는 목표 속도로 동작합니다. 모든 `Flip`의 타임스탬프를 수집하고, 종료 시 창마다 하나씩 플롯을 그려 요청된 마감 시각(deadline)을 얼마나 잘 맞췄는지 보여 줍니다.

`'nrwins'`를 생략하면 두 개의 창만으로 간단한 테스트를 수행합니다. 한 창은 10초 뒤에, 다른 창은 20초 뒤에 `Flip`합니다.

선택적 매개변수 `'separateScreens'`를 0이 아닌 값으로 설정하면, 여러 화면 창을 동일한 디스플레이 화면 0에 열지 않고 각 창을 별도의 화면에 엽니다. 운영체제는 창이 서로 다른 디스플레이에 배치되었는지 여부에 따라 창 `Flip`을 처리하는 내부 알고리즘과 방식을 크게 달리하므로, 단일 화면과 다중 화면 간에 성능 차이가 클 수 있습니다. 또한 각 운영체제도 서로 다르게 동작합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/MultiWindowLockStepTest.m`
