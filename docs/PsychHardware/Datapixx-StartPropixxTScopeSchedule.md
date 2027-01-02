# Datapixx('StartPropixxTScopeSchedule') — T-Scope 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartPropixxTScopeSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartPropixxTScopeSchedule.md)

미리 설정한 PROPixx T-Scope 이미지 재생 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxTScopeSchedule', 0, 1000, 1000, 1, 1000);
Datapixx('StartPropixxTScopeSchedule');
Datapixx('RegWrRd');   % 실제 하드웨어 스케줄 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, `SetPropixxTScopeSchedule`의 `scheduleOnset` 경과 후 첫 T-Scope 이미지가 커버 페이지를 교체합니다.
- `StartPropixxTScopeSchedule`를 여러 번 호출할 때는 매 호출마다 직전에 `SetPropixxTScopeSchedule`을 먼저 호출해야 합니다. 예시는 `Propixx10kHzTScopeDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartPropixxTScopeSchedule](https://psychtoolbox.org/docs/Datapixx-StartPropixxTScopeSchedule) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md), [Datapixx('StopPropixxTScopeSchedule')](Datapixx-StopPropixxTScopeSchedule.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('EnablePropixxTScopePrepRequest')](Datapixx-EnablePropixxTScopePrepRequest.md), [Datapixx('WritePropixxTScopePages')](Datapixx-WritePropixxTScopePages.md)</sub>
