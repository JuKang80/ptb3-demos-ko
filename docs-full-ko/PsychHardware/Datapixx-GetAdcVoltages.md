# Datapixx('GetAdcVoltages') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcVoltages
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAdcVoltages') — ADC 최근 샘플 전압 조회](../../docs/PsychHardware/Datapixx-GetAdcVoltages.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[adcDataVoltages, adcRefVoltages] = Datapixx('GetAdcVoltages');
```

모든 ADC 입력 채널에서 마지막으로 샘플링된 전압 목록을 반환합니다.

- `adcDataVoltages`: 아날로그 데이터 입력 전압입니다.
- `adcRefVoltages`: 차동 수집(differential acquisition)에 사용할 수 있는 추가 기준(reference) 입력 전압입니다.

마지막 ADC 샘플이 발생한 시점은 ADC 프리러닝(free-running) 설정에 따라 달라집니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableAdcFreeRunning`, `EnableDacAdcLoopback`, `SetAdcSchedule`
