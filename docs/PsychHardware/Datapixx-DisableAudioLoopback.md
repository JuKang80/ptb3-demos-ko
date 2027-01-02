# Datapixx('DisableAudioLoopback') — 오디오 출력-입력 내부 루프백 끄기

> 📘 원문 번역본: [Datapixx('DisableAudioLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableAudioLoopback.md)

오디오 출력에서 오디오 입력으로 연결된 내부 루프백을 끄고, 외부 마이크·라인 입력 잭의 실제 오디오 신호를 수집하도록 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('InitAudio');
Datapixx('DisableAudioLoopback');   % 외부 입력 잭 신호 수집 모드로 전환
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableAudioLoopback'`만 전달 | — |

## 주의할 점

- 내부 루프백 테스트를 마친 뒤 실제 마이크·외부 입력을 녹음하려면 이 명령을 호출하고 `RegWrRd`로 하드웨어에 반영해야 합니다.
- 마이크 입력 구성과 전체 흐름은 `DatapixxMicrophone*Demo` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableAudioLoopback](https://psychtoolbox.org/docs/Datapixx-DisableAudioLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableAudioLoopback')](Datapixx-EnableAudioLoopback.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSource')](Datapixx-SetMicrophoneSource.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md)</sub>
