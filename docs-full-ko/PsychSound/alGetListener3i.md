# alGetListener3i — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/alGetListener3i
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [alGetListener3i — OpenAL 리스너 정수 3성분 속성 조회](../../docs/PsychSound/alGetListener3i.md)

---

##### > Psychtoolbox > PsychSound > MOAL > wrap

`alGetListener3i` — OpenAL 함수 `alGetListener3i`에 대한 인터페이스입니다.

### 사용법 (Usage)

```matlab
[ value1, value2, value3 ] = alGetListener3i( param )
```

### 대응하는 C 함수 (C function)

```c
void alGetListener3i(ALenum param, ALint* value1, ALint* value2, ALint* value3)
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/wrap/alGetListener3i.m`
