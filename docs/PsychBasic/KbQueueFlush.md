# KbQueueFlush — 키보드 큐 비우기

- 원문: https://psychtoolbox.org/docs/KbQueueFlush
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
nflushed = KbQueueFlush([deviceIndex][flushType=1])
```

KbQueue와/또는 KbQueue 이벤트 버퍼를 비워요. 기본적으로 `flushType`을 생략하면 KbQueue 이벤트만 삭제돼요. 다른 `flushType`은 KbQueue 이벤트 버퍼에 영향을 주지만, 그 용도에는 KbEventFlush() 함수를 쓰는 편이 나아요.

- `flushType`이 0이면 현재 큐에 있는 이벤트 수만 반환해요.
- `flushType`이 1이면 KbQueueCheck로 반환되는 이벤트만 비워요. 기본값이에요.
- `flushType`이 2이면 KbEventGet으로 반환되는 이벤트만 비워요.
- `flushType`이 3이면 KbQueueCheck와 KbEventGet 양쪽으로 반환되는 이벤트를 모두 비워요.
- `flushType`이 4이면 유효하게 매핑된 ASCII `CookedKey` 필드가 있는 키 누름 이벤트 수만 반환해요.

큐에서 처리되지 않은 이벤트를 모두 제거하고 이미 채점된 이벤트를 0으로 만들어요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease
