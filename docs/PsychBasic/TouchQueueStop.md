# TouchQueueStop — 터치 이벤트 수집 중지

> 📘 원문 번역본: [TouchQueueStop — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchQueueStop.md)

지정한 터치 입력 장치에서 해당 터치 큐로의 터치 이벤트 전달을 중지합니다.

## 자주 쓰는 예시

```matlab
TouchQueueStop(touchDeviceIndex);               % 터치 이벤트 수집 중지
TouchEventFlush(touchDeviceIndex);              % 필요 시 남은 이벤트 비우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 터치 이벤트 전달을 중지할 터치 입력 장치 인덱스 | 필수 |

## 주의할 점

- `TouchQueueStop`은 이벤트 전달만 멈추며 큐 자체를 해제하지 않습니다. 실험이 끝나 큐 자원을 반환하려면 `TouchQueueRelease`를 추가로 호출합니다.
- 다시 수집을 재개할 때는 같은 장치에 `TouchQueueStart`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchQueueStop](https://psychtoolbox.org/docs/TouchQueueStop) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventGet](TouchEventGet.md), [TouchEventFlush](TouchEventFlush.md)</sub>
