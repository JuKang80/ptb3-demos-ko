# Datapixx('EnableAudioLoopback') — 오디오 출력-입력 내부 루프백 켜기

> 📘 원문 번역본: [Datapixx('EnableAudioLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableAudioLoopback.md)

오디오 출력 시스템에서 재생 중인 신호를 오디오 입력 시스템으로 직접 되돌려 받는 내부 루프백 모드를 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('InitAudio');
Datapixx('EnableAudioLoopback');    % 오디오 출력→입력 내부 루프백 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableAudioLoopback'`만 전달 | — |

## 주의할 점

- 루프백으로 획득한 데이터는 출력 볼륨과 입력 게인 설정을 무시하며, 원본 출력 샘플과 정확히 동일한 값으로 들어옵니다.
- 오디오 입력 녹음·분석 코드를 외부 마이크 없이 테스트할 때 유용하며, 실제 녹음 전에는 `DisableAudioLoopback`으로 해제합니다(예제: `DatapixxMicrophone*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableAudioLoopback](https://psychtoolbox.org/docs/Datapixx-EnableAudioLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableAudioLoopback')](Datapixx-DisableAudioLoopback.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md)</sub>
