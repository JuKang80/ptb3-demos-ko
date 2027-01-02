# Datapixx('InitAudio') — 오디오·마이크 초기 상태 설정

> 📘 원문 번역본: [Datapixx('InitAudio') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-InitAudio.md)

오디오 출력 및 마이크 입력 하위 시스템을 사용하기 전에 초기 상태로 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('InitAudio');  % 오디오/마이크 하위 시스템 초기화
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'InitAudio'`만 전달 | — |

## 주의할 점

- 다른 모든 오디오 재생 및 마이크 녹음 관련 `Datapixx` 명령을 호출하기 전에 먼저 한 번 실행해야 합니다.
- 호출 후 `RegWrRd`를 실행해 장치 레지스터에 적용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-InitAudio](https://psychtoolbox.org/docs/Datapixx-InitAudio) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md)</sub>
