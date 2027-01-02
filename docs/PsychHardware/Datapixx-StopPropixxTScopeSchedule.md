# Datapixx('StopPropixxTScopeSchedule') — T-Scope 스케줄 정지

> 📘 원문 번역본: [Datapixx('StopPropixxTScopeSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopPropixxTScopeSchedule.md)

실행 중인 PROPixx T-Scope 이미지 재생 스케줄을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopPropixxTScopeSchedule');
Datapixx('RegWrRd');   % 실제 하드웨어 T-Scope 스케줄 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 종료됩니다.
- `SetPropixxTScopeSchedule`에서 `maxScheduleFrames`에 `0`이 아닌 값을 지정했다면 `StopPropixxTScopeSchedule`을 호출하지 않아도 자동 종료됩니다. 예시는 `Propixx10kHzTScopeDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopPropixxTScopeSchedule](https://psychtoolbox.org/docs/Datapixx-StopPropixxTScopeSchedule) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md)</sub>
