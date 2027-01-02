# SimpleVoiceTriggerDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleVoiceTriggerDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleVoiceTriggerDemo — 음성 트리거 데모](../../docs/PsychDemos/SimpleVoiceTriggerDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SimpleVoiceTriggerDemo([triggerlevel=0.1][, device])
```

새로운 Psychtoolbox 사운드 드라이버인 `PsychPortAudio()`를 이용해 "음성 트리거(voice trigger)"를 구현하는 아주 기본적인 사용법을 시연합니다. 이 데모는 실제로 "음성 반응 시간(voice response time)"만 수집하며, 응답 음성 자체는 저장하지 않습니다. 응답이 담긴 사운드 벡터 자체를 실제로 가져와 저장하는 방법은 `BasicSoundInputDemo`를 참고하십시오.

어떤 경우든 반드시 외부 측정 장비를 사용하여 사운드 하드웨어의 정확한 타이밍을 검증해야 합니다(예: `PsychPortAudioTimingTest` 스크립트와 함께 측정하거나, 대략적인 점검용으로 `AudioFeedbackLatencyTest` 사용). 이 검증은 시스템 소프트웨어, 하드웨어, 또는 Psychtoolbox 설치에 큰 변경이 있을 때마다 한 번만 수행하면 되지만, 이러한 검증을 생략할 합리적인 방법은 없습니다!

이를 구현하는 두 가지 서로 다른 방법을 시연합니다. 자세한 내용은 이 파일의 소스 코드를 읽어 보십시오.

### 방법 I (In method I):

"응답 창(response window)"이 5초로 고정됩니다. 응답을 일찍 하든, 늦게 하든, 전혀 하지 않든 한 시행은 항상 5초 동안 지속됩니다.

### 방법 II (In method II):

기본 녹음 장치에서 소리를 캡처하며, 진폭(amplitude)이 지정한 `'triggerlevel'`을 초과할 때까지 대기합니다.

진폭이 `triggerlevel`을 초과하면 소리 캡처를 중단하고, 시스템 시간 기준의 추정 "음성 시작 시점(voice onset)"을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SimpleVoiceTriggerDemo.m`
