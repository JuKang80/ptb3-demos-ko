# LoadGenerator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/LoadGenerator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [LoadGenerator — CPU 인위적 부하 생성 보조 함수](../../docs/PsychTests/LoadGenerator.md)

---

##### > Psychtoolbox > PsychTests

```matlab
LoadGenerator([yieldmsecs=0])
```

빈 `while` 루프를 가능한 한 빠르게 실행하여 CPU 부하를 생성합니다.

선택적으로 0이 아닌 `'yieldmsecs'` 인자를 지정하여 각 루프 반복마다 `'yieldmsecs'`밀리초 동안 CPU를 양보하도록 지시함으로써 부하를 줄일 수 있습니다.

이 함수는 스스로 반환하지 않으므로 `CTRL+C`를 눌러 중단해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/LoadGenerator.m`
