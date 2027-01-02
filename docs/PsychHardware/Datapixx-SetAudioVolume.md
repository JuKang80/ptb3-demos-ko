# Datapixx('SetAudioVolume') — 오디오 재생 볼륨 설정

> 📘 원문 번역본: [Datapixx('SetAudioVolume') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetAudioVolume.md)

Datapixx의 3.5mm 스테레오 잭과 내부 스피커의 좌/우 오디오 재생 볼륨을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetAudioVolume', 0.5);                 % 잭·스피커 양쪽 귀 동일 볼륨
Datapixx('SetAudioVolume', [0.8 0.2; 0.8 0.2]);  % 1열=스테레오 잭, 2열=스피커
Datapixx('SetAudioVolume', 0, 0);                % source=0 상태에서 스피커 음소거
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `volume` | 볼륨 배열(행 1개=양쪽 귀, 행 2개=1행 왼쪽·2행 오른쪽 / 열 1개=잭·스피커 공통, 열 2개=1열 3.5mm 스테레오 잭·2열 내부 스피커) | 필수 |
| `source` | `0`=코드에서 직접 볼륨 변경, `1`=DATAPixx가 오디오 파형 볼륨을 증폭 | `0` |

## 주의할 점

- 내부 스피커를 음소거하려면 반드시 `source`를 `0`으로 설정한 상태에서 볼륨을 내려야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetAudioVolume](https://psychtoolbox.org/docs/Datapixx-SetAudioVolume) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('WriteAudioBuffer')](Datapixx-WriteAudioBuffer.md), [Datapixx('StartAudioSchedule')](Datapixx-StartAudioSchedule.md), [Datapixx('StopAudioSchedule')](Datapixx-StopAudioSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md)</sub>
