# Eyelink('Command') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-Command
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('Command') — 트래커로 링크 명령 전송](../../docs/PsychHardware/Eyelink-Command.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('Command', 'formatstring', [...])
```

링크 명령을 서식화하여 전송합니다. `printf()`와 동일하게 사용합니다. 인자로는 문자(char)와 정수(int)만 허용됩니다! 명령 결과를 반환하며, 명령 완료까지 500 msec를 대기합니다.
