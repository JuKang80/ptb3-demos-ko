# Datapixx('DisableDacAdcLoopback') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-DisableDacAdcLoopback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('DisableDacAdcLoopback') — DAC-ADC 내부 루프백 끄기](../../docs/PsychHardware/Datapixx-DisableDacAdcLoopback.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('DisableDacAdcLoopback');
```

DAC 출력에서 ADC 입력으로 이어지는 내부 루프백(loopback)을 비활성화합니다. 이로 인해 ADC 채널에서 읽은 전압은 실제 아날로그 입력을 보고하게 됩니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableDacAdcLoopback`, `GetAdcStatus`
