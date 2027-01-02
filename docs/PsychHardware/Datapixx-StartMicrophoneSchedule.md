# Datapixx('StartMicrophoneSchedule') — 오디오 획득 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartMicrophoneSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartMicrophoneSchedule.md)

미리 설정한 마이크 오디오 획득 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMicrophoneSchedule', 0, 48000, 48000);   % 48kHz, 1초 획득 설정
Datapixx('StartMicrophoneSchedule');
Datapixx('RegWrRd');                                  % 실제 하드웨어 획득 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, `SetMicrophoneSchedule`의 `scheduleOnset` 경과 후 첫 샘플을 획득합니다.
- `StartMicrophoneSchedule`를 호출할 때마다 반드시 직전에 `SetMicrophoneSchedule` 호출이 선행해야 합니다. 예제는 `DatapixxMicrophone*Demo`, `DatapixxAudioFeedbackDemo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartMicrophoneSchedule](https://psychtoolbox.org/docs/Datapixx-StartMicrophoneSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('StopMicrophoneSchedule')](Datapixx-StopMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md), [Datapixx('ReadMicrophoneBuffer')](Datapixx-ReadMicrophoneBuffer.md)</sub>
