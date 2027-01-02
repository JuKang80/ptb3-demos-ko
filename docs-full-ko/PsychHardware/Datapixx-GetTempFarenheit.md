# Datapixx('GetTempFarenheit') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetTempFarenheit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetTempFarenheit') — 섀시 내부 온도 조회(화씨)](../../docs/PsychHardware/Datapixx-GetTempFarenheit.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
tempFarenheit = Datapixx('GetTempFarenheit');
```

Datapixx 섀시(chassis) 내부의 온도를 화씨(degrees Farenheit) 단위로 반환합니다. 185F를 초과하여 작동하면 Datapixx 사양에 부정적인 영향을 미칠 수 있습니다.

### 관련 항목 (See also)

`GetTempCelcius`
