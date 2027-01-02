# Datapixx('SetMicrophoneSource') — 오디오 입력 소스 설정

> 📘 원문 번역본: [Datapixx('SetMicrophoneSource') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetMicrophoneSource.md)

Datapixx 오디오 입력을 받을 커넥터(마이크 또는 라인 레벨 입력)와 증폭 게인을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMicrophoneSource', 1);        % MIC IN 선택(기본 gain=100)
Datapixx('SetMicrophoneSource', 2, 10);    % Audio IN 선택, gain=10
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `source` | 입력 소스 코드(`1`=MIC IN 무전원 마이크, `2`=Audio IN 라인 레벨 1V RMS) | 필수 |
| `gain` | 입력 신호 증폭 배율(`1`~`1000`) | 마이크 `100`, 라인 레벨 `1` |

## 주의할 점

- "MIC IN" 잭은 2V 바이어스가 있는 고임피던스 입력(무전원 마이크용)이고, "Audio IN" 잭은 라인 레벨(1V RMS) 입력(전원 마이크·표준 라인 아웃용)입니다.
- 예시는 `DatapixxMicrophone*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetMicrophoneSource](https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSource) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md)</sub>
