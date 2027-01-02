# Datapixx('GetMicrophoneGroupDelay') — 마이크 입력 군지연 조회

> 📘 원문 번역본: [Datapixx('GetMicrophoneGroupDelay') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetMicrophoneGroupDelay.md)

지정한 샘플레이트에서 `MIC IN` 잭에 입력된 전압이 오디오 입력 스케줄에 획득되기까지의 군지연(group delay)을 초 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
sampleRate = 48000;
micDelay = Datapixx('GetMicrophoneGroupDelay', sampleRate);  % 입력 군지연(초)
onsetTime = max(0, 0.1 - micDelay);                          % 수집 시작 시각 보정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sampleRate` | 마이크 입력 샘플레이트(Hz) | 필수 |
| `delay` *(반환)* | `MIC IN` 입력 군지연 시간(초) | — |

## 주의할 점

- CODEC 동작 특성상 군지연은 `sampleRate`에 따라 달라집니다.
- 오디오 획득 타이밍을 정밀하게 맞추려면 `SetMicrophoneSchedule` 호출 전에 `scheduleOnset` 인자에서 이 값을 빼서 보정합니다(예제: `DatapixxAudioFeedbackDemo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetMicrophoneGroupDelay](https://psychtoolbox.org/docs/Datapixx-GetMicrophoneGroupDelay) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('GetAudioGroupDelay')](Datapixx-GetAudioGroupDelay.md)</sub>
