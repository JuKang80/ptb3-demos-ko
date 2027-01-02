# Datapixx('SetPropixxTScopeProgram') — T-Scope 마이크로코드 프로그램 전송

> 📘 원문 번역본: [Datapixx('SetPropixxTScopeProgram') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxTScopeProgram.md)

PROPixx T-Scope 시스템에 프레임 인덱스와 제시 횟수로 구성된 마이크로코드 프로그램을 전송합니다.

## 자주 쓰는 예시

```matlab
program = [0 10; 1 5; 2 0];              % [프레임 인덱스, 제시 횟수]
Datapixx('SetPropixxTScopeProgram', program);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `program` | 2열 배열(각 행이 마이크로코드 명령 1개: 1열=제시할 프레임 인덱스, 2열=제시 횟수; 최대 1024행) | 필수 |

## 주의할 점

- PROPixx는 최대 `1024`개의 마이크로코드 명령을 지원합니다.
- 프레임 제시 횟수(2열)가 `0`이면 프로그램이 마지막 프레임을 계속 유지해 보여 줍니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgram](https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgram) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md), [Datapixx('SetPropixxTScopeMode')](Datapixx-SetPropixxTScopeMode.md), [Datapixx('SetPropixxTScopeProgramAddress')](Datapixx-SetPropixxTScopeProgramAddress.md)</sub>
