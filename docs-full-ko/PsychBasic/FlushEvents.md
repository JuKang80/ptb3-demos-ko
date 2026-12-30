# FlushEvents — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FlushEvents
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FlushEvents — 이벤트 큐에 쌓인 키 입력 이벤트 비우기](../../docs/PsychBasic/FlushEvents.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
FlushEvents(['mouseUp'],['mouseDown'],['keyDown'],['autoKey'],['update'],...)
```

시스템 이벤트 큐(system event queue)에서 이벤트를 제거합니다.

지정한 유형의 모든 이벤트를 이벤트 큐에서 제거합니다. 인자는 어떤 순서로 전달해도 됩니다. 빈 문자열은 무시됩니다.

이 함수의 여러 제한 사항과 주의사항, 그리고 대체로 더 나은 대안을 파악하려면 `'help ListenChar'`를 주의 깊게 읽어 보세요.

`FlushEvents`는 Psychtoolbox-2와의 하위 호환성을 위해 모든 인자를 받지만, 실제로는 `'keyDown'`(또는 인자를 전혀 주지 않은 경우)만 키 입력(keypress) 이벤트를 제거합니다. 키 입력 이외의 다른 이벤트는 지원되지 않습니다.

---

### 관련 항목 (See also)

`GetChar`, `CharAvail`, `FlushEvents`, `EventAvail`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/FlushEvents.m`
