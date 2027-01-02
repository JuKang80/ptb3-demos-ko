# Datapixx('StartAdcSchedule') — ADC 수집 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartAdcSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartAdcSchedule.md)

미리 설정한 ADC 아날로그 수집 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetAdcSchedule', 0, 1000, 10000);   % 1kHz, 10000샘플 설정
Datapixx('StartAdcSchedule');
Datapixx('RegWrRd');                          % 실제 하드웨어 스케줄 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, 그로부터 `SetAdcSchedule`의 `scheduleOnset` 경과 후 첫 샘플을 수집합니다.
- `StartAdcSchedule`를 여러 번 호출할 때는 매 호출마다 직전에 `SetAdcSchedule`을 다시 호출해야 합니다. 예제는 `DatapixxAdc*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartAdcSchedule](https://psychtoolbox.org/docs/Datapixx-StartAdcSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md), [Datapixx('StopAdcSchedule')](Datapixx-StopAdcSchedule.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('ReadAdcBuffer')](Datapixx-ReadAdcBuffer.md)</sub>
