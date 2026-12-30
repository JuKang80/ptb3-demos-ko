# GetBusTicks — OS X 시스템 버스 틱 수 조회

> 📘 원문 번역본: [GetBusTicks — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetBusTicks.md)

OS X에서 시스템 시작 이후 경과한 시스템 버스 틱(system bus ticks) 수를 반환합니다. 표준 초 단위 고정밀 시간 측정에는 `GetBusTicks` 대신 `GetSecs`를 사용합니다.

## 자주 쓰는 예시

```matlab
startTicks = GetBusTicks;                       % 측정 시작 시점의 버스 틱 조회
elapsedTicks = GetBusTicks - startTicks;        % 경과한 버스 틱 수 계산
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 시스템 시작 이후 경과한 버스 틱 수 반환 | — |

## 주의할 점

- OS X 전용 함수이며 OS 9와 Windows에서는 존재하지 않습니다. 버스 틱 시계 주기는 CPU 모델과 클록 속도에 따라 달라집니다(구식 1/60.15초 단위의 `GetTicks`와 다름).
- 표준 초 단위와 OS 독립적인 고정밀 타이밍이 필요한 실험 코드에서는 `GetSecs`를 사용합니다.
- MATLAB에서 MEX·M 파일을 처음 호출할 때는 디스크 로드에 수백 밀리초가 걸리므로, 정밀 타이밍 구간 전에 사용할 함수를 미리 호출하고 변수를 사전 할당합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetBusTicks](https://psychtoolbox.org/docs/GetBusTicks) · 확인: 2026-12-26 · 관련: [GetBusTicksTick](GetBusTicksTick.md), [GetSecs](GetSecs.md), [GetSecsTick](GetSecsTick.md), [GetTicks](GetTicks.md), [GetTicksTick](GetTicksTick.md)</sub>
