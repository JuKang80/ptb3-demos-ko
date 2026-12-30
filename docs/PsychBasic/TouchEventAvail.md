# TouchEventAvail — 터치 큐에 대기 중인 이벤트 수 조회

> 📘 원문 번역본: [TouchEventAvail — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchEventAvail.md)

지정한 터치 입력 장치의 터치 큐에 현재 쌓여 있는 이벤트 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
numAvailable = TouchEventAvail(touchDeviceIndex);
if numAvailable > 0
    [touchEvent, numRemaining] = TouchEventGet(touchDeviceIndex, window);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 대기 중인 이벤트 수를 조회할 터치 입력 장치 인덱스 | 필수 |

## 주의할 점

- `TouchQueueCreate`로 터치 큐를 생성하고 `TouchQueueStart`로 수집을 시작한 장치에 대해 호출합니다.
- 이 함수는 이벤트 개수만 확인하며 버퍼에서 이벤트를 제거하지 않습니다. 이벤트를 꺼내려면 `TouchEventGet`, 버퍼를 비우려면 `TouchEventFlush`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchEventAvail](https://psychtoolbox.org/docs/TouchEventAvail) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueStop](TouchQueueStop.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventGet](TouchEventGet.md), [TouchEventFlush](TouchEventFlush.md)</sub>
