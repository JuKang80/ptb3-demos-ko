# GetBusTicksTick — OS X 시스템 버스 틱 주기 조회

> 📘 원문 번역본: [GetBusTicksTick — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetBusTicksTick.md)

OS X에서 `GetBusTicks` 시계의 1틱 주기(period)를 반환합니다. 표준 초 단위 고정밀 타이밍에는 `GetBusTicks` 계열 대신 `GetSecs`를 사용합니다.

## 자주 쓰는 예시

```matlab
busTickPeriod = GetBusTicksTick;                % GetBusTicks 시계의 1틱 주기 조회
startTicks = GetBusTicks;                       % 측정 시작 시점의 버스 틱 기록
elapsedTicks = GetBusTicks - startTicks;        % 경과한 버스 틱 수 계산
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 `GetBusTicks` 시계의 주기 반환 | — |

## 주의할 점

- OS X 전용 함수이며 OS 9와 Windows에서는 존재하지 않습니다.
- 버스 틱 시계의 주기는 CPU 모델과 클록 속도에 따라 달라지며, 시계 주파수는 `Screen('Computer')`가 반환하는 구조체의 `hw.busfreq` 필드에서 확인할 수 있습니다.
- OS 독립적인 초 단위 고정밀 타이밍이 필요한 실험 코드에서는 `GetSecs`와 `GetSecsTick`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetBusTicksTick](https://psychtoolbox.org/docs/GetBusTicksTick) · 확인: 2026-12-26 · 관련: [GetBusTicks](GetBusTicks.md), [GetSecs](GetSecs.md), [GetSecsTick](GetSecsTick.md), [Computer](../Screen/Computer.md)</sub>
