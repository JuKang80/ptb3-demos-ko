# KbQueueStart — 키보드 큐로 이벤트 전달 시작

> 📘 원문 번역본: [KbQueueStart — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueStart.md)

지정한 입력 장치의 키보드 이벤트를 생성된 큐로 전달하기 시작합니다.

## 자주 쓰는 예시

```matlab
KbQueueCreate;                                  % 기본 입력 장치용 키보드 큐 생성
KbQueueStart;                                   % 큐로 키보드 이벤트 전달 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 전달을 시작할 키보드 큐의 장치 인덱스 | 기본 키보드 큐 시작 |

## 주의할 점

- 호출 전 반드시 `KbQueueCreate`로 큐를 먼저 생성해야 하며, `KbQueueStart`를 호출하기 전에는 이벤트가 큐에 기록되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueStart](https://psychtoolbox.org/docs/KbQueueStart) · 확인: 2026-12-22 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
