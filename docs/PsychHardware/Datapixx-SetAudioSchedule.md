# Datapixx('SetAudioSchedule') — 자율 오디오 파형 재생 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetAudioSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetAudioSchedule.md)

오디오 파형을 자율적으로 재생할 지연, 샘플 레이트, 길이, 채널 모드와 버퍼 구성을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('WriteAudioBuffer', waveData, 16e6);         % RAM 버퍼에 파형 미리 저장
Datapixx('SetAudioSchedule', 0, 48000, size(waveData, 2), 3); % 48kHz 스테레오 재생
Datapixx('StartAudioSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작부터 첫 오디오 샘플 재생까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 초당 오디오 샘플 수(`8000`~`96000`) | 필수 |
| `maxScheduleFrames` | 재생할 총 프레임 수(`0`이면 `StopAudioSchedule`로 멈출 때까지 계속 재생) | 필수 |
| `lrMode` | 좌/우 귀 출력 모드(`0`=MONO, `1`=LEFT, `2`=RIGHT, `3`=STEREO) | `0` (MONO) |
| `bufferBaseAddress` | 파형 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `16e6` |
| `numBufferFrames` | Datapixx 내부 RAM 파형 버퍼 크기 | `maxScheduleFrames` |

## 주의할 점

- `lrMode`를 `3`(STEREO)으로 고르면 `WriteAudioBuffer`로 2행 데이터를 내려받아야 합니다.
- `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면 원형 버퍼로 동작하므로, `GetAudioStatus`의 `freeBufferFrames`를 확인하며 스트리밍 모드의 `WriteAudioBuffer`로 데이터를 채웁니다(주기 파형 버퍼 갱신에도 활용 가능).
- `StartAudioSchedule`를 호출할 때마다 반드시 그 앞에 `SetAudioSchedule` 호출이 선행해야 합니다. 하드웨어 타이밍은 마이크로초 정밀도이며, 예시는 `DatapixxSimonGame`, `DatapixxAudio*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetAudioSchedule](https://psychtoolbox.org/docs/Datapixx-SetAudioSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('WriteAudioBuffer')](Datapixx-WriteAudioBuffer.md), [Datapixx('GetAudioGroupDelay')](Datapixx-GetAudioGroupDelay.md), [Datapixx('StartAudioSchedule')](Datapixx-StartAudioSchedule.md), [Datapixx('StopAudioSchedule')](Datapixx-StopAudioSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md)</sub>
