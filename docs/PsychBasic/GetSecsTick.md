# GetSecsTick — GetSecs 시계 1틱 해상도 조회

> 📘 원문 번역본: [GetSecsTick — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetSecsTick.md)

`GetSecs` 시계의 1틱(tick)이 몇 초에 해당하는지 초 단위의 분수 값으로 반환합니다. 시스템 고정밀 시계의 최소 시간 단위를 확인할 때 사용합니다.

## 자주 쓰는 예시

```matlab
tickDurationSecs = GetSecsTick;                 % GetSecs 시계의 1틱 길이(초) 조회
fprintf('Clock tick: %.9f s\n', tickDurationSecs);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 `GetSecs` 시계의 1틱 길이(초) 반환 | — |

## 주의할 점

- `GetSecs`가 사용하는 시스템 고정밀 시계의 최소 시간 해상도를 초 단위 분수 값으로 돌려줍니다.
- 구버전 호환용 `GetTicksTick`·`GetBusTicksTick` 대신 현대 PTB-3에서는 `GetSecs`와 `GetSecsTick`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetSecsTick](https://psychtoolbox.org/docs/GetSecsTick) · 확인: 2026-12-26 · 관련: [GetSecs](GetSecs.md), [WaitTicks](WaitTicks.md), [GetTicks](GetTicks.md), [GetTicksTick](GetTicksTick.md), [GetBusTicks](GetBusTicks.md), [GetBusTicksTick](GetBusTicksTick.md)</sub>
