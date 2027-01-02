# MultiWindowLockStepTest — 다중 창 병렬 비동기 Flip 테스트

> 📘 원문 번역본: [MultiWindowLockStepTest — 원문 충실 번역](../../docs-full-ko/PsychTests/MultiWindowLockStepTest.md)

`Screen('AsyncFlipBegin')`과 `Screen('AsyncFlipCheckEnd')`를 사용해 여러 온스크린 창에서 독립적인 비동기 Flip을 병렬로 몇 개까지 안정적으로 처리할 수 있는지 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
MultiWindowLockStepTest;        % 2개 창 단순 테스트 (10초·20초 뒤 각각 Flip)
MultiWindowLockStepTest(4);     % 화면 0에서 4개 창 병렬 비동기 Flip 측정
MultiWindowLockStepTest(2, 1);  % 2개 창을 서로 다른 디스플레이 화면에 열어 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `nrwins` | 병렬로 구동할 온스크린 창 개수 (`i`번째 창은 `i`번째 VBL 주사 간격마다 Flip 목표; `[]` 지정 시 2개) | 2개 창 단순 지연 Flip(10초·20초) 테스트 실행 |
| `separateScreens` | `0`이 아니면 모든 창을 화면 0 대신 각기 별도 디스플레이 화면에 생성 | `0` (화면 0에 모든 창 생성) |

## 주의할 점

- 단일 디스플레이와 다중 디스플레이에서는 운영체제가 Flip과 버퍼 스왑에 사용하는 내부 알고리즘이 크게 달라 성능 차이가 발생할 수 있으며, OS별로도 거동이 다릅니다.
- 측정이 끝나면 수집한 Flip 타임스탬프를 바탕으로 창마다 목표 마감 시점 준수 여부를 그래프로 출력합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/MultiWindowLockStepTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiWindowLockStepTest](https://psychtoolbox.org/docs/MultiWindowLockStepTest) · 확인: 2026-12-25 · 관련: [AsyncFlipBegin](../Screen/AsyncFlipBegin.md), [AsyncFlipCheckEnd](../Screen/AsyncFlipCheckEnd.md), [AsyncFlipEnd](../Screen/AsyncFlipEnd.md), [AsyncFlipTest](AsyncFlipTest.md)</sub>
