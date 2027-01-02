# Datapixx('GetAudioGroupDelay') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAudioGroupDelay
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAudioGroupDelay') — 오디오 출력 군지연 조회](../../docs/PsychHardware/Datapixx-GetAudioGroupDelay.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
delay = Datapixx('GetAudioGroupDelay', sampleRate);
```

Datapixx Audio OUT 군지연(group delay)을 초 단위로 반환합니다.

이는 스케줄이 CODEC으로 데이터 샘플을 전송한 시점부터 해당 샘플이 Datapixx의 "Audio OUT" 잭에서 최대 출력에 도달하는 시점까지의 시간입니다. CODEC의 동작 방식 때문에 이 지연 시간은 샘플 레이트(sample rate)의 함수입니다. 오디오 자극 타이밍의 정밀도를 극대화하려면 `SetAudioSchedule`을 호출하기 전에 `scheduleOnset` 매개변수에서 이 값을 뺄 수 있습니다.

예시는 `DatapixxAudioFeedbackDemo`를 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetAudioSchedule`
