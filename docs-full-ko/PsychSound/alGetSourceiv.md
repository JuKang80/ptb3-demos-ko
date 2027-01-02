# alGetSourceiv — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/alGetSourceiv
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [alGetSourceiv — OpenAL 음원 정수 벡터 속성 조회](../../docs/PsychSound/alGetSourceiv.md)

---

##### > Psychtoolbox > PsychSound > MOAL > wrap

`alGetSourceiv` — OpenAL 함수 `alGetSourceiv`에 대한 인터페이스입니다.

### 사용법 (Usage)

```matlab
values = alGetSourceiv( sid, param )
```

### 대응하는 C 함수 (C function)

```c
void alGetSourceiv(ALuint sid, ALenum param, ALint* values)
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/wrap/alGetSourceiv.m`
