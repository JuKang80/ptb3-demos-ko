# Datapixx('StopMicrophoneSchedule') — 오디오 획득 스케줄 중지

> 📘 원문 번역본: [Datapixx('StopMicrophoneSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopMicrophoneSchedule.md)

실행 중인 마이크 오디오 획득 스케줄을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopMicrophoneSchedule');
Datapixx('RegWrRd');   % 실제 하드웨어 오디오 획득 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 종료됩니다.
- `SetMicrophoneSchedule`에서 `maxScheduleFrames`에 `0`이 아닌 값을 지정했다면 `StopMicrophoneSchedule`을 호출하지 않아도 자동 종료됩니다. 예제는 `DatapixxMicrophone*Demo`, `DatapixxAudioFeedbackDemo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopMicrophoneSchedule](https://psychtoolbox.org/docs/Datapixx-StopMicrophoneSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('StartMicrophoneSchedule')](Datapixx-StartMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md)</sub>
