# Datapixx('StopAudioSchedule') — 오디오 파형 재생 스케줄 중지

> 📘 원문 번역본: [Datapixx('StopAudioSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopAudioSchedule.md)

실행 중인 오디오 파형 재생 스케줄을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopAudioSchedule');
Datapixx('RegWrRd');   % 실제 하드웨어 오디오 재생 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 종료됩니다.
- `SetAudioSchedule`에서 `maxScheduleFrames`에 `0`이 아닌 값을 지정했다면 `StopAudioSchedule`을 호출하지 않아도 자동 종료됩니다. 예제는 `DatapixxAudio*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopAudioSchedule](https://psychtoolbox.org/docs/Datapixx-StopAudioSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('StartAudioSchedule')](Datapixx-StartAudioSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md)</sub>
