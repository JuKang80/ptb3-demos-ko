# GetTicksTick — GetTicks 시계 1틱 주기 조회

> 📘 원문 번역본: [GetTicksTick — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetTicksTick.md)

`GetTicks` 시계의 1틱 주기(period)를 초 단위로 반환합니다. 이 값은 정의상 항상 `1/60.15`초입니다.

## 자주 쓰는 예시

```matlab
tickPeriodSecs = GetTicksTick;                  % GetTicks 시계 주기(1/60.15초) 조회
startTicks = GetTicks;                          % 기준 시점의 시스템 틱 기록
elapsedSecs = (GetTicks - startTicks) * tickPeriodSecs;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 `GetTicks` 시계의 1틱 주기(`1/60.15`초) 반환 | — |

## 주의할 점

- `1/60.15`초(약 16.625ms)는 구버전 호환용 레거시 틱 단위이며, 현대 PTB-3 실험에서는 고정밀 시계인 `GetSecs`와 `GetSecsTick`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetTicksTick](https://psychtoolbox.org/docs/GetTicksTick) · 확인: 2026-12-26 · 관련: [GetTicks](GetTicks.md), [GetSecs](GetSecs.md), [GetSecsTick](GetSecsTick.md), [GetBusTicks](GetBusTicks.md), [GetBusTicksTick](GetBusTicksTick.md)</sub>
