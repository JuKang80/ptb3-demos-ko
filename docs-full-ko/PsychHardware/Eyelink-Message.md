# Eyelink('Message') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-Message
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('Message') — EDF 파일에 이벤트 메시지 기록](../../docs/PsychHardware/Eyelink-Message.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('Message', 'formatstring', [...])
```

링크 메시지를 서식화하여 전송합니다. `printf()`와 동일하게 사용합니다.
인자로는 문자(char)와 정수(int)만 허용됩니다!
전송 오류가 발생하면 해당 오류를 반환합니다.
