# Datapixx('GetAdcRanges') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcRanges
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAdcRanges') — ADC 채널별 입력 전압 범위 조회](../../docs/PsychHardware/Datapixx-GetAdcRanges.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
adcRanges = Datapixx('GetAdcRanges');
```

모든 ADC 채널의 최소/최대 입력 전압을 담은 2차원 배열(`2`행 x `nChans`열)을 반환합니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`GetAdcVoltages`, `SetAdcSchedule`
