# KbQueueFlush — 키보드 큐 비우기

> 📘 원문 번역본: [KbQueueFlush — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueFlush.md)

키보드 큐의 미처리 이벤트를 모두 제거하고 이미 채점된 이벤트를 `0`으로 초기화합니다. `flushType`으로 비울 버퍼 범위를 고르거나 남은 이벤트 수만 조회할 수 있습니다.

## 자주 쓰는 예시

```matlab
KbQueueFlush;                                   % 기본 큐의 KbQueueCheck용 이벤트 비우기
numFlushed = KbQueueFlush([], 3);               % KbQueueCheck와 KbEventGet 버퍼 모두 비우기
pendingEvents = KbQueueFlush([], 0);            % 비우지 않고 현재 큐의 이벤트 수만 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 비울 키보드 큐의 장치 인덱스 | 기본 키보드 큐 |
| `flushType` | `0`: 이벤트 수만 반환, `1`: `KbQueueCheck`용 이벤트 비우기, `2`: `KbEventGet`용 이벤트 비우기, `3`: 양쪽 모두 비우기, `4`: 유효 ASCII `CookedKey`가 있는 키 누름 이벤트 수만 반환 | `1` |

반환값 `nflushed`는 비워진 이벤트 수(또는 `flushType`이 `0`·`4`일 때 조회된 이벤트 수)입니다.

## 주의할 점

- `KbEventGet`용 이벤트 버퍼만 비울 때는 `flushType`을 지정하는 대신 전용 함수 `KbEventFlush()`를 사용하는 편이 좋습니다.
- `KbQueueWait` 바로 직전에 호출하면 진입 시점의 눌림 상태를 잃어 `forWhat` 판정이 어긋날 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueFlush](https://psychtoolbox.org/docs/KbQueueFlush) · 확인: 2026-12-22 · 관련: [KbEventFlush](KbEventFlush.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueRelease](KbQueueRelease.md)</sub>
