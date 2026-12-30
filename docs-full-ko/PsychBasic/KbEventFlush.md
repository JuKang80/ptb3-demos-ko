# KbEventFlush — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbEventFlush
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbEventFlush — 키보드 큐 이벤트 버퍼 비우기](../../docs/PsychBasic/KbEventFlush.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
nflushed = KbEventFlush([deviceIndex])
```

키보드 큐의 이벤트 버퍼를 비웁니다. 지정한 키보드 큐의 키보드 이벤트 버퍼에 저장된 모든 이벤트를 제거하고, 제거된 이벤트의 개수를 선택적 반환 인자 `'nflushed'`로 반환합니다.

기본적으로 기본 키보드 큐의 이벤트 버퍼를 비우지만, `'deviceIndex'`를 지정하여 `'deviceIndex'`와 연결된 큐의 버퍼를 비울 수 있습니다.

키보드 이벤트 버퍼는 키보드 큐가 수집한 정보에 접근하는 또 다른 방법입니다. 이벤트 버퍼를 사용하기 전에는 항상 `KbQueueCreate()`로 "상위 키보드 큐(parent keyboard queue)"를 생성하고 `KbQueueStart()`를 호출하여 키 이벤트 기록을 활성화해야 합니다. 구체적인 방법은 `"help KbQueueCreate"` 등을 참고합니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbEventFlush.m`
