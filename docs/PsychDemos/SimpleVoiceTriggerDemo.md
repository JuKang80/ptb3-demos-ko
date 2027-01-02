# SimpleVoiceTriggerDemo — 음성 트리거 데모

> 📘 원문 번역본: [SimpleVoiceTriggerDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleVoiceTriggerDemo.md)

`PsychPortAudio`로 음성 입력 진폭이 임계치를 넘는 시점을 감지해 음성 반응시간(voice trigger)을 측정하는 기본 데모입니다.

## 자주 쓰는 예시

```matlab
SimpleVoiceTriggerDemo;       % 기본 임계치(0.1)와 기본 녹음 장치로 실행
SimpleVoiceTriggerDemo(0.2);  % 음성 감지 진폭 임계치를 0.2로 지정해 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `triggerlevel` | 음성 시작을 감지할 오디오 진폭 임계치 | `0.1` |
| `device` | 소리 캡처에 사용할 오디오 입력 장치 ID | 기본 녹음 장치 |

## 주의할 점

- 음성 반응시간만 수집하며 녹음된 음성 파형 자체는 저장하지 않습니다. 음성 벡터를 직접 저장하려면 `BasicSoundInputDemo`를 참고합니다.
- 소스 코드에서 두 가지 방식을 비교합니다. 방법 I은 반응 여부와 무관하게 5초 반응 창을 고정 유지하고, 방법 II는 기본 녹음 장치에서 진폭이 `triggerlevel`을 넘으면 캡처를 멈추고 추정 음성 시작 시점을 시스템 시간으로 반환합니다.
- 실제 실험 전에는 반드시 외부 측정 장비와 `PsychPortAudioTimingTest`(또는 간이 테스트 `AudioFeedbackLatencyTest`)로 사운드 하드웨어 타이밍을 검증해야 합니다. 시스템 소프트웨어·하드웨어·PTB 설치에 큰 변경이 있을 때마다 다시 확인하며, 파일 위치는 `Psychtoolbox/PsychDemos/SimpleVoiceTriggerDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleVoiceTriggerDemo](https://psychtoolbox.org/docs/SimpleVoiceTriggerDemo) · 확인: 2026-12-26 · 관련: [BasicSoundInputDemo](BasicSoundInputDemo.md), [PsychPortAudioTimingTest](../PsychTests/PsychPortAudioTimingTest.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
