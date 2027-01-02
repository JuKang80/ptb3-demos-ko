# Datapixx('GetSupplyVoltage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetSupplyVoltage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetSupplyVoltage') — +5V 외부 어댑터 공급 전압 조회](../../docs/PsychHardware/Datapixx-GetSupplyVoltage.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
supplyVoltage = Datapixx('GetSupplyVoltage');
```

외부 +5V AC 어댑터에서 공급되는 전압을 반환합니다. Datapixx가 정상 동작하기 위한 공칭 범위는 4.75–5.25 V입니다.

### 관련 항목 (See also)

`GetSupplyCurrent`, `Is5VFault`
