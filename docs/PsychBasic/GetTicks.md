# GetTicks — 시스템 시작 이후 경과 틱 수 조회

> 📘 원문 번역본: [GetTicks — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetTicks.md)

시스템 시작 이후 경과한 시스템 틱(system ticks) 수를 반환합니다. 1틱은 `1/60.15`초이며, 정밀한 시간 측정에는 `GetSecs` 또는 `WaitSecs`를 사용합니다.

## 자주 쓰는 예시

```matlab
startTicks = GetTicks;                          % 기준 시점의 시스템 틱 조회
elapsedTicks = GetTicks - startTicks;           % 경과한 틱 수 계산 (1틱 = 1/60.15초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 시스템 시작 이후 경과한 시스템 틱 수 반환 | — |

## 주의할 점

- 1틱(약 16.625ms) 단위의 구버전 호환 레거시 함수입니다. 더 정밀한 타이밍이 필요한 실험 코드에서는 `GetSecs`와 `WaitSecs`를 사용합니다.
- MATLAB에서 MEX·M 파일을 처음 호출할 때는 디스크 로드에 수백 밀리초가 걸리므로, 정밀 타이밍 구간 전에 사용할 함수를 미리 호출하고 변수를 사전 할당합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetTicks](https://psychtoolbox.org/docs/GetTicks) · 확인: 2026-12-26 · 관련: [WaitTicks](WaitTicks.md), [GetTicksTick](GetTicksTick.md), [GetSecs](GetSecs.md), [GetSecsTick](GetSecsTick.md), [WaitSecs](WaitSecs.md), [GetChar](GetChar.md), [GetBusTicks](GetBusTicks.md), [GetBusTicksTick](GetBusTicksTick.md)</sub>
