# KbEventFlush — 키보드 큐 이벤트 버퍼 비우기

> 📘 원문 번역본: [KbEventFlush — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbEventFlush.md)

키보드 큐의 이벤트 버퍼에 저장된 모든 이벤트를 제거하고, 지워진 이벤트 수를 반환합니다.

## 자주 쓰는 예시

```matlab
KbQueueCreate;                                  % 기본 키보드 큐 생성
KbQueueStart;                                   % 키 이벤트 백그라운드 기록 시작
numFlushed = KbEventFlush;                      % 버퍼의 기존 이벤트를 모두 비우고 개수 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 버퍼를 비울 키보드 큐의 장치 인덱스 | 기본 키보드 큐의 이벤트 버퍼 비움 |

## 주의할 점

- 이벤트 버퍼를 사용하려면 호출 전 반드시 `KbQueueCreate`로 부모 키보드 큐를 만들고 `KbQueueStart`로 키 이벤트 기록을 시작해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbEventFlush](https://psychtoolbox.org/docs/KbEventFlush) · 확인: 2026-12-25 · 관련: [KbEventAvail](KbEventAvail.md), [KbEventGet](KbEventGet.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
