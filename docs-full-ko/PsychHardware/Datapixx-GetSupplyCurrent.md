# Datapixx('GetSupplyCurrent') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetSupplyCurrent
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetSupplyCurrent') — +5V 외부 어댑터 공급 전류 조회](../../docs/PsychHardware/Datapixx-GetSupplyCurrent.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
supplyCurrent = Datapixx('GetSupplyCurrent');
```

외부 +5V AC 어댑터에서 공급되는 전류(암페어, A 단위)를 반환합니다. 이 값은 어댑터의 정격(일반적으로 4 A)을 초과하지 않아야 합니다.

### 관련 항목 (See also)

`GetSupplyVoltage`, `Is5VFault`
