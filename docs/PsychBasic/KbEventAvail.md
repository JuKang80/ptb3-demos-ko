# KbEventAvail — 키보드 큐 이벤트 버퍼의 대기 이벤트 수 조회

> 📘 원문 번역본: [KbEventAvail — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbEventAvail.md)

키보드 큐의 이벤트 버퍼에 현재 기록되어 대기 중인 이벤트 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
KbQueueCreate;                                  % 기본 키보드 큐 생성
KbQueueStart;                                   % 키 이벤트 백그라운드 기록 시작
numEvents = KbEventAvail;                       % 이벤트 버퍼에 쌓인 이벤트 수 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 버퍼를 조회할 키보드 큐의 장치 인덱스 | 기본 키보드 큐의 이벤트 버퍼 조회 |

## 주의할 점

- 이벤트 버퍼는 키보드 큐가 수집한 데이터에 접근하는 인터페이스이므로, 호출 전 반드시 `KbQueueCreate`로 부모 키보드 큐를 만들고 `KbQueueStart`로 키 이벤트 기록을 시작해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbEventAvail](https://psychtoolbox.org/docs/KbEventAvail) · 확인: 2026-12-25 · 관련: [KbEventGet](KbEventGet.md), [KbEventFlush](KbEventFlush.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
