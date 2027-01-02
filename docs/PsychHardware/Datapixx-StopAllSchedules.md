# Datapixx('StopAllSchedules') — 모든 스케줄 일괄 중지

> 📘 원문 번역본: [Datapixx('StopAllSchedules') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopAllSchedules.md)

실행 중인 DAC·ADC·DOUT·DIN·AUD·AUX·MIC 스케줄을 한 번에 모두 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopAllSchedules');
Datapixx('RegWrRd');   % 실행 중인 모든 하드웨어 스케줄 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄 중지는 다음 `RegWr*` 명령을 실행할 때 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopAllSchedules](https://psychtoolbox.org/docs/Datapixx-StopAllSchedules) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('StartDacSchedule')](Datapixx-StartDacSchedule.md), [Datapixx('StopDacSchedule')](Datapixx-StopDacSchedule.md)</sub>
