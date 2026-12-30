# TouchEventFlush — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TouchEventFlush
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TouchEventFlush — 터치 큐 이벤트 버퍼 비우기](../../docs/PsychBasic/TouchEventFlush.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
nflushed = TouchEventFlush(deviceIndex)
```

터치 큐의 이벤트 버퍼를 비웁니다. 지정한 큐의 이벤트 버퍼에 저장된 모든 이벤트를 제거합니다. 제거된 이벤트의 개수는 선택적 반환 인자 `'nflushed'`로 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/TouchEventFlush.m`
