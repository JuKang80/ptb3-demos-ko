# Datapixx('GetMicrophoneGroupDelay') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetMicrophoneGroupDelay
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetMicrophoneGroupDelay') — 마이크 입력 군지연 조회](../../docs/PsychHardware/Datapixx-GetMicrophoneGroupDelay.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
delay = Datapixx('GetMicrophoneGroupDelay', sampleRate);
```

Datapixx Microphone IN 군지연(group delay)을 초 단위로 반환합니다.

이는 DATAPixx의 "MIC IN" 잭에 전압이 나타난 시점부터 오디오 입력 스케줄이 그 전압을 수집하는 시점까지의 시간입니다. CODEC의 동작 방식 때문에 이 지연 시간은 샘플 레이트(sample rate)의 함수입니다. 오디오 수집 타이밍의 정밀도를 극대화하려면 `SetMicrophoneSchedule`을 호출하기 전에 `scheduleOnset` 매개변수에서 이 값을 뺄 수 있습니다.

예시는 `DatapixxAudioFeedbackDemo`를 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetMicrophoneSchedule`
