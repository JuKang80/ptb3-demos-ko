# Datapixx('GetAudioGroupDelay') — 오디오 출력 군지연 조회

> 📘 원문 번역본: [Datapixx('GetAudioGroupDelay') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAudioGroupDelay.md)

지정한 샘플레이트에서 오디오 샘플이 CODEC으로 전달된 뒤 `Audio OUT` 잭에 최대 출력으로 나타나기까지의 군지연(group delay)을 초 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
sampleRate = 48000;
audioDelay = Datapixx('GetAudioGroupDelay', sampleRate);  % 군지연(초)
onsetTime = max(0, 0.1 - audioDelay);                     % 정밀 시작 시각 보정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sampleRate` | 오디오 재생 샘플레이트(Hz) | 필수 |
| `delay` *(반환)* | `Audio OUT` 출력 군지연 시간(초) | — |

## 주의할 점

- CODEC 특성상 군지연은 `sampleRate`에 따라 달라집니다.
- 오디오 자극 타이밍을 가장 정밀하게 맞추려면 `SetAudioSchedule` 호출 전에 `scheduleOnset`에서 이 값을 빼서 보정합니다(예제: `DatapixxAudioFeedbackDemo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAudioGroupDelay](https://psychtoolbox.org/docs/Datapixx-GetAudioGroupDelay) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('GetMicrophoneGroupDelay')](Datapixx-GetMicrophoneGroupDelay.md)</sub>
