# Datapixx('SetPropixxTScopeSchedule') — T-Scope 재생 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetPropixxTScopeSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxTScopeSchedule.md)

PROPixx에서 T-Scope 이미지 시퀀스를 재생할 지연, 속도, 길이, 시작 페이지와 페이지 수를 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxTScopeSchedule', 0, 1000, 1000, 1, 1000);   % 1kHz, 1000프레임 재생
Datapixx('StartPropixxTScopeSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작 후 두 번째 T-Scope 페이지가 커버 페이지를 교체할 때까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 페이지 제시 속도(단일 숫자: 정수 페이지/초, 2원소 `[속도, 단위]`: 단위 `1`=정수 페이지/초, `2`=DVI 정수 페이지/비디오 프레임, `3`=배정밀도 초/페이지) | 필수 |
| `maxScheduleFrames` | 재생할 총 프레임 수(`0`이면 `StopPropixxTScopeSchedule`로 멈출 때까지 계속 재생) | 필수 |
| `startPage` | PROPixx RAM 버퍼 시작 위치("커버 페이지"이며 `EnablePropixxTScopePrepRequest` 시 최초 표시) | `1` |
| `nPages` | 시퀀스에 쓸 PROPixx RAM 내 이미지 프레임 수(초과 시 커버 페이지 다음 페이지로 순환) | `maxScheduleFrames` |

## 주의할 점

- 어떤 `scheduleRate` 형식을 쓰더라도 프레임 속도는 `10kHz`를 넘을 수 없습니다.
- `StartPropixxTScopeSchedule`를 호출하기 전에 `WritePropixxTScopePages`로 `startPage` 주소에 이미지를 먼저 내려받아야 합니다.
- `StartPropixxTScopeSchedule`를 호출할 때마다 반드시 그 앞에 `SetPropixxTScopeSchedule` 호출이 선행해야 합니다. 하드웨어 타이밍은 마이크로초 정밀도이며, 예시는 `Propixx10kHzTScopeDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxTScopeSchedule](https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeSchedule) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('EnablePropixxTScopePrepRequest')](Datapixx-EnablePropixxTScopePrepRequest.md), [Datapixx('WritePropixxTScopePages')](Datapixx-WritePropixxTScopePages.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md), [Datapixx('StopPropixxTScopeSchedule')](Datapixx-StopPropixxTScopeSchedule.md)</sub>
