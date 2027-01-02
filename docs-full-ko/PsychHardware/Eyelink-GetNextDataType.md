# Eyelink('GetNextDataType') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-GetNextDataType
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('GetNextDataType') — 링크 큐의 다음 항목 유형 확인](../../docs/PsychHardware/Eyelink-GetNextDataType.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
type = Eyelink('GetNextDataType')
```

다음 큐(queue) 항목의 유형을 반환합니다. 샘플이면 `SAMPLE_TYPE`, 항목이 없으면 `0`, 그 외의 경우에는 이벤트 코드(event code)를 반환합니다.
