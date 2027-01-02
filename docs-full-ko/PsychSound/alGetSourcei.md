# alGetSourcei — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/alGetSourcei
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [alGetSourcei — OpenAL 음원 단일 정수 속성 조회](../../docs/PsychSound/alGetSourcei.md)

---

##### > Psychtoolbox > PsychSound > MOAL > wrap

`alGetSourcei` — OpenAL 함수 `alGetSourcei`에 대한 인터페이스입니다.

### 사용법 (Usage)

```matlab
value = alGetSourcei( sid, param )
```

### 대응하는 C 함수 (C function)

```c
void alGetSourcei(ALuint sid, ALenum param, ALint* value)
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/wrap/alGetSourcei.m`
