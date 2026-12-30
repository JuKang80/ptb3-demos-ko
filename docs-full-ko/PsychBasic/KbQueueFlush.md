# KbQueueFlush — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueFlush
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueFlush — 키보드 큐 비우기](../../docs/PsychBasic/KbQueueFlush.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
nflushed = KbQueueFlush([deviceIndex][flushType=1])
```

`KbQueue` 및/또는 `KbQueue` 이벤트 버퍼를 비웁니다. 기본적으로 `flushType`을 생략하면 `KbQueue`의 이벤트만 삭제됩니다. 다른 `'flushType'` 값은 `KbQueue` 이벤트 버퍼에도 영향을 미치지만, 이벤트 버퍼를 비울 때는 대신 `KbEventFlush()` 함수를 사용하는 편이 좋습니다.

- `'flushType'`이 `0`이면, 현재 큐에 쌓여 있는 이벤트의 개수만 반환합니다.
- `'flushType'`이 `1`이면, `KbQueueCheck`가 반환하는 이벤트만 비웁니다. 이것이 기본값입니다.
- `'flushType'`이 `2`이면, `KbEventGet`이 반환하는 이벤트만 비웁니다.
- `'flushType'`이 `3`이면, `KbQueueCheck`와 `KbEventGet`이 반환하는 이벤트를 모두 비웁니다.
- `'flushType'`이 `4`이면, 유효하게 매핑된 ASCII `CookedKey` 필드를 가진 키 눌림(key-press) 이벤트의 개수만 반환합니다.

큐에서 처리되지 않은 모든 이벤트를 제거하고, 이미 채점된 이벤트를 모두 `0`으로 초기화합니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueFlush.m`
