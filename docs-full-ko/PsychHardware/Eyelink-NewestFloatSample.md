# Eyelink('NewestFloatSample') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-NewestFloatSample
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('NewestFloatSample') — 최신 float 시선 샘플 가져오기](../../docs/PsychHardware/Eyelink-NewestFloatSample.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
sample = Eyelink('NewestFloatSample')
```

가장 최근에 수신한 float 샘플의 복사본을 만듭니다. 새 샘플이 없거나 오류가 발생하면 `-1`을 반환합니다.
