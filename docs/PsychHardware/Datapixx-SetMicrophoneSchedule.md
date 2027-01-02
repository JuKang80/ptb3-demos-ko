# Datapixx('SetMicrophoneSchedule') — 오디오 입력 획득 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetMicrophoneSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetMicrophoneSchedule.md)

마이크 또는 라인 입력 오디오를 자율적으로 수집할 지연, 샘플 레이트, 길이, 채널 모드와 버퍼 구성을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMicrophoneSchedule', 0, 48000, 96000, 0);   % 48kHz 모노, 96000샘플 수집
Datapixx('StartMicrophoneSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작부터 첫 오디오 샘플 수집까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 초당 오디오 샘플 수(`8000`~`96000`) | 필수 |
| `maxScheduleFrames` | 수집할 총 샘플 수(`0`이면 `StopMicrophoneSchedule`로 멈출 때까지 계속 수집) | 필수 |
| `lrMode` | 좌/우 채널 저장 모드(`0`=MONO 평균, `1`=LEFT, `2`=RIGHT, `3`=STEREO) | `0` (MONO) |
| `bufferBaseAddress` | 수집 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `20e6` |
| `numBufferFrames` | Datapixx 내부 RAM 수집 버퍼 크기 | `maxScheduleFrames` |

## 주의할 점

- 오디오 입출력이 타이밍 자원을 공유하므로, 이 함수를 호출하면 오디오 출력 속도도 `scheduleRate`와 같도록 덮어씁니다. `lrMode=3`(STEREO)이면 `ReadMicrophoneBuffer`가 2행 데이터를 반환합니다.
- `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면 원형 버퍼로 동작하므로, `GetMicrophoneStatus`의 `newBufferFrames`를 확인하며 스트리밍 모드의 `ReadMicrophoneBuffer`로 데이터를 읽어옵니다.
- `StartMicrophoneSchedule`를 호출할 때마다 반드시 그 앞에 `SetMicrophoneSchedule` 호출이 선행해야 합니다. 예시는 `DatapixxMicrophone*Demo`, `DatapixxAudioFeedbackDemo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule](https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSource')](Datapixx-SetMicrophoneSource.md), [Datapixx('GetMicrophoneGroupDelay')](Datapixx-GetMicrophoneGroupDelay.md), [Datapixx('StartMicrophoneSchedule')](Datapixx-StartMicrophoneSchedule.md), [Datapixx('StopMicrophoneSchedule')](Datapixx-StopMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md), [Datapixx('ReadMicrophoneBuffer')](Datapixx-ReadMicrophoneBuffer.md)</sub>
