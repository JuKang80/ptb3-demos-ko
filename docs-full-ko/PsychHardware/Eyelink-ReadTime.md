# Eyelink('ReadTime') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ReadTime
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ReadTime') — 트래커 시간 요청 응답 읽기](../../docs/PsychHardware/Eyelink-ReadTime.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[time =] Eyelink('ReadTime')
```

`eyelink_request_time()`에 대한 응답이 도착했는지 확인합니다.
반환값: 응답이 없으면 `0`, 그렇지 않으면 시간(`time`)을 반환합니다.
