# Datapixx('StartDacSchedule') — DAC 파형 재생 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartDacSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartDacSchedule.md)

미리 설정한 DAC 아날로그 파형 재생 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDacSchedule', 0, 10000, 10000);   % 10kHz, 10000샘플 설정
Datapixx('StartDacSchedule');
Datapixx('RegWrRd');                           % 실제 하드웨어 스케줄 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, `SetDacSchedule`의 `scheduleOnset` 경과 후 첫 파형 샘플이 DAC에 출력됩니다.
- `StartDacSchedule`를 여러 번 호출할 때는 매 호출마다 직전에 `SetDacSchedule`을 먼저 호출해야 합니다. 예제는 `DatapixxDac*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartDacSchedule](https://psychtoolbox.org/docs/Datapixx-StartDacSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md), [Datapixx('StopDacSchedule')](Datapixx-StopDacSchedule.md), [Datapixx('GetDacStatus')](Datapixx-GetDacStatus.md)</sub>
