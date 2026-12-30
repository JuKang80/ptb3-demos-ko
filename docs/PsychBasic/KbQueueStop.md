# KbQueueStop — 키보드 큐로 새 이벤트 전달 중단

> 📘 원문 번역본: [KbQueueStop — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueStop.md)

지정한 입력 장치에서 새 키보드 이벤트가 큐로 전달되는 것을 멈춥니다. 이미 큐에 들어간 이벤트 데이터는 지워지지 않아 `KbQueueCheck`로 계속 가져올 수 있습니다.

## 자주 쓰는 예시

```matlab
KbQueueStop;                                    % 새 키보드 이벤트 수집 중단
[pressed, firstPress] = KbQueueCheck;           % 중단 직전까지 큐에 쌓인 이벤트 조회
KbQueueRelease;                                 % 큐 자원 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 전달을 중단할 키보드 큐의 장치 인덱스 | 기본 키보드 큐 중단 |

## 주의할 점

- `KbQueueStop`은 새 이벤트 전달만 중단하며 이미 기록된 데이터와 큐 자원은 유지합니다. 기록을 비우려면 `KbQueueFlush`, 자원을 해제하려면 `KbQueueRelease`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueStop](https://psychtoolbox.org/docs/KbQueueStop) · 확인: 2026-12-22 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
