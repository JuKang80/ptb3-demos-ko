# Datapixx('StartAudioSchedule') — 오디오 파형 재생 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartAudioSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartAudioSchedule.md)

미리 설정한 오디오 파형 재생 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetAudioSchedule', 0, 48000, 48000);   % 48kHz, 1초 재생 설정
Datapixx('StartAudioSchedule');
Datapixx('RegWrRd');                             % 실제 하드웨어 재생 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, 그로부터 `SetAudioSchedule`의 `scheduleOnset` 경과 후 첫 파형 샘플이 재생됩니다.
- `StartAudioSchedule`를 호출할 때마다 반드시 직전에 `SetAudioSchedule` 호출이 선행해야 합니다. 예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartAudioSchedule](https://psychtoolbox.org/docs/Datapixx-StartAudioSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('StopAudioSchedule')](Datapixx-StopAudioSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md)</sub>
