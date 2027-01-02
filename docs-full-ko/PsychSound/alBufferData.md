# alBufferData — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/alBufferData
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [alBufferData — OpenAL 버퍼에 오디오 데이터 적재](../../docs/PsychSound/alBufferData.md)

---

##### > Psychtoolbox > PsychSound > MOAL > wrap

`alBufferData` — OpenAL 함수 `alBufferData`에 대한 인터페이스입니다.

### 사용법 (Usage)

```matlab
alBufferData( bid, format, data, size, freq )
```

### 대응하는 C 함수 (C function)

```c
void alBufferData(ALuint bid, ALenum format, const ALvoid* data, ALsizei size, ALsizei freq)
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/wrap/alBufferData.m`
