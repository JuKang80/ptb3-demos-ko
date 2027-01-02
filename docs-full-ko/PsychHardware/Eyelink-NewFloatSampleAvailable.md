# Eyelink('NewFloatSampleAvailable') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-NewFloatSampleAvailable
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('NewFloatSampleAvailable') — 새 float 샘플 수신 여부 확인](../../docs/PsychHardware/Eyelink-NewFloatSampleAvailable.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
NewOrOld = Eyelink('NewFloatSampleAvailable')
```

새로운 (float) 샘플을 사용할 수 있는지 확인합니다.
샘플이 없거나 오류가 있으면 `-1`, 이전(old) 샘플이면 `0`, 새(new) 샘플이면 `1`을 반환합니다.
