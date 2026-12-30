# KbQueueRelease — 키보드 큐 자원 해제

> 📘 원문 번역본: [KbQueueRelease — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueRelease.md)

지정한 키보드 큐와 관련된 메모리와 백그라운드 자원을 해제합니다. 호출 후 다른 `KbQueue*` 함수를 다시 쓰려면 `KbQueueCreate`를 먼저 호출해야 합니다.

## 자주 쓰는 예시

```matlab
KbQueueStop;                                    % 키보드 이벤트 수집 중단
KbQueueRelease;                                 % 기본 장치 키보드 큐 자원 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 자원을 해제할 키보드 큐의 장치 인덱스 | 기본 키보드 큐 해제 |

## 주의할 점

- `clear mex` 같은 정리 시점에 자동으로 호출되므로 생략할 수 있지만, 생략하면 메모리가 계속 할당된 채 추가 백그라운드 스레드가 불필요하게 실행됩니다.
- `KbQueueRelease` 호출 뒤 `KbQueueCreate`를 다시 호출하지 않고 다른 `KbQueue*` 함수를 실행하면 오류가 발생합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueRelease](https://psychtoolbox.org/docs/KbQueueRelease) · 확인: 2026-12-22 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md)</sub>
