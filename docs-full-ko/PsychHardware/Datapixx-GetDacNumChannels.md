# Datapixx('GetDacNumChannels') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDacNumChannels
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDacNumChannels') — DAC 출력 채널 수 조회](../../docs/PsychHardware/Datapixx-GetDacNumChannels.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
dacNumChannels = Datapixx('GetDacNumChannels');
```

Datapixx의 DAC(디지털-아날로그 변환기, Digital to Analog Converter) 출력 채널 수를 반환합니다. 현재 Datapixx에는 정밀 아날로그 파형 생성을 위해 최대 1 MHz로 갱신할 수 있는 16비트 DAC 채널 4개가 있습니다.

예시는 `DatapixxDac*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDacVoltages`, `SetDacSchedule`
