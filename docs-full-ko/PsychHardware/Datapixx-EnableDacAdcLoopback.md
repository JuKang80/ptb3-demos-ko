# Datapixx('EnableDacAdcLoopback') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableDacAdcLoopback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableDacAdcLoopback') — DAC-ADC 내부 루프백 켜기](../../docs/PsychHardware/Datapixx-EnableDacAdcLoopback.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableDacAdcLoopback');
```

DAC 출력에서 ADC 입력으로 이어지는 내부 루프백(loopback)을 활성화합니다. 이로 인해 DAC 출력 채널에 프로그래밍된 전압이 ADC 입력 채널에 나타납니다. 이 편리한 기능은 아날로그 수집 및 분석 루틴을 개발할 때 유용합니다. DAC 스케줄러에서 재생하는 시뮬레이션된 아날로그 파형을 사용하여 루틴을 테스트할 수 있습니다.

시스템에 DAC 채널보다 ADC 채널이 더 많으므로 다음과 같은 루프백 매핑이 사용됩니다.

- `DAC0`은 `ADC0/2/4/6/8/10/12/14`를 구동합니다.
- `DAC1`은 `ADC1/3/5/7/9/11/13/15`를 구동합니다.
- `DAC2`는 `REF0`를 구동합니다.
- `DAC3`는 `REF1`을 구동합니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`DisableDacAdcLoopback`, `GetAdcStatus`
