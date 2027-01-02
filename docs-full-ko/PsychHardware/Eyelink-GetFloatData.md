# Eyelink('GetFloatData') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-GetFloatData
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('GetFloatData') — 버퍼에서 다음 샘플·이벤트 복사](../../docs/PsychHardware/Eyelink-GetFloatData.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
item = Eyelink('GetFloatData', type)
```

마지막 항목(item)의 복사본을 만듭니다. `Eyelink('GetNextDatatype')`에서 반환된 `type`을 전달해야 합니다. 해당 항목을 반환합니다.
