# TouchEventFlush — 터치 큐 이벤트 버퍼 비우기

> 📘 원문 번역본: [TouchEventFlush — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchEventFlush.md)

지정한 터치 큐의 이벤트 버퍼에 쌓여 있는 모든 터치 이벤트를 제거하고, 제거한 이벤트 개수를 선택적으로 반환합니다.

## 자주 쓰는 예시

```matlab
numFlushed = TouchEventFlush(touchDeviceIndex); % 새 시행 시작 전 이전 터치 이벤트 비우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 버퍼를 비울 터치 입력 장치 인덱스 | 필수 |

선택 반환값 `nflushed`로 실제로 제거된 이벤트 수를 확인할 수 있습니다.

## 주의할 점

- 새 시행(trial)을 시작하기 전이나 `TouchEventGet`에서 터치 데이터 유실(`Type == 5`)이 감지된 뒤 버퍼를 깨끗이 정리할 때 호출합니다.
- 큐 자체를 중지하거나 해제하지 않고 버퍼에 쌓인 이벤트만 삭제하므로, 수집을 멈추려면 `TouchQueueStop`, 큐를 해제하려면 `TouchQueueRelease`를 따로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchEventFlush](https://psychtoolbox.org/docs/TouchEventFlush) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueStop](TouchQueueStop.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventGet](TouchEventGet.md)</sub>
