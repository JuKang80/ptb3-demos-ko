# Datapixx('StopAdcSchedule') — ADC 수집 스케줄 종료

> 📘 원문 번역본: [Datapixx('StopAdcSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopAdcSchedule.md)

실행 중인 ADC 아날로그 수집 스케줄을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopAdcSchedule');
Datapixx('RegWrRd');   % 실제 하드웨어 스케줄 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 종료됩니다.
- `SetAdcSchedule`에서 `maxScheduleFrames`에 `0`이 아닌 값을 지정했다면 `StopAdcSchedule` 없이도 지정 프레임 도달 시 자동 종료됩니다. 예제는 `DatapixxAdc*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopAdcSchedule](https://psychtoolbox.org/docs/Datapixx-StopAdcSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md), [Datapixx('StartAdcSchedule')](Datapixx-StartAdcSchedule.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md)</sub>
