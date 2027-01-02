# Eyelink('RequestTime') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-RequestTime
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('RequestTime') — 트래커 시간 갱신 요청 보내기](../../docs/PsychHardware/Eyelink-RequestTime.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('RequestTime')
```

트래커 시간 갱신 요청을 전송합니다.
반환값: 성공하면 `0`, 그렇지 않으면 링크 오류 코드를 반환합니다.
