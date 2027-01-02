# Eyelink('ReadFromTracker') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ReadFromTracker
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ReadFromTracker') — 트래커 변수 값을 문자열로 읽기](../../docs/PsychHardware/Eyelink-ReadFromTracker.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result, reply] = Eyelink('ReadFromTracker', VariableName);
```

트래커가 값을 읽어 텍스트 문자열로 반환할 텍스트 변수 이름 `VariableName`을 전송합니다.
마지막 읽기 요청에 대한 응답 텍스트를 반환합니다.
