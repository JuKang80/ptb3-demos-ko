# Datapixx('GetAdcNumChannels') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcNumChannels
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAdcNumChannels') — ADC 입력 채널 수 조회](../../docs/PsychHardware/Datapixx-GetAdcNumChannels.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
adcNumChannels = Datapixx('GetAdcNumChannels');
```

Datapixx의 ADC(아날로그-디지털 변환기, Analog to Digital Converter) 입력 채널 수를 반환합니다. 현재 Datapixx에는 16비트 해상도의 ADC 채널 16개가 있습니다. 이 ADC들은 최대 200 kHz 속도로 동시 샘플링(simultaneous sampling)이 가능합니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`GetAdcVoltages`, `SetAdcSchedule`
