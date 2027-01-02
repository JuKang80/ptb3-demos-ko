# alSourceUnqueueBuffers — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/alSourceUnqueueBuffers
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [alSourceUnqueueBuffers — OpenAL 음원 큐에서 완료 버퍼 제거](../../docs/PsychSound/alSourceUnqueueBuffers.md)

---

##### > Psychtoolbox > PsychSound > MOAL > wrap

`alSourceUnqueueBuffers` — OpenAL 함수 `alSourceUnqueueBuffers`에 대한 인터페이스입니다.

### 사용법 (Usage)

```matlab
alSourceUnqueueBuffers( sid, numEntries, bids )
```

### 대응하는 C 함수 (C function)

```c
void alSourceUnqueueBuffers(ALuint sid, ALsizei numEntries, ALuint* bids)
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/wrap/alSourceUnqueueBuffers.m`
