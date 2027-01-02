# Datapixx('SetDacVoltages') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDacVoltages
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDacVoltages') — DAC 채널 전압 설정](../../docs/PsychHardware/Datapixx-SetDacVoltages.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDacVoltages', channelVoltagePairs);
```

DAC 채널 목록의 전압을 설정합니다.

- `channelVoltagePairs`: DAC 채널과 각 채널에 연결된 전압의 목록입니다. 예를 들어 `Datapixx('SetDacVoltages', [0 2.5 3 -2.5])`는 DAC 채널 0을 `+2.5V`로, DAC 채널 3을 `-2.5V`로 설정합니다. 2D 배열도 전달할 수 있습니다. 예를 들어 `Datapixx('SetDacVoltages', [0:3 ; 5 4 3 2])`는 `ch0`을 `5V`, `ch1`을 `4V`, `ch2`를 `3V`, `ch3`을 `2V`로 설정합니다.

예시는 `DatapixxDac*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`GetDacVoltages`, `SetDacSchedule`, `EnableDacAdcLoopback`
