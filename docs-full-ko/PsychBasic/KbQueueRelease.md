# KbQueueRelease — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueRelease
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueRelease — 키보드 큐 자원 해제](../../docs/PsychBasic/KbQueueRelease.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
KbQueueRelease([deviceIndex])
```

큐와 관련된 자원을 해제합니다. 한 번 호출하고 나면 다른 루틴을 사용하기 전에 반드시 `KbQueueCreate`를 다시 호출해야 합니다.

이 루틴은 정리 시점(예: `'clear mex'`가 호출될 때)에 자동으로 호출되므로 생략할 수도 있지만, 그 대가로 메모리가 계속 할당되어 있고 추가 스레드가 불필요하게 실행된 상태로 남게 됩니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueRelease.m`
