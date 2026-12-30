# TouchQueueStart — 터치 이벤트 수집 시작

> 📘 원문 번역본: [TouchQueueStart — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchQueueStart.md)

지정한 터치 입력 장치에서 발생하는 터치 이벤트를 해당 터치 큐로 전달하기 시작합니다.

## 자주 쓰는 예시

```matlab
TouchQueueCreate(window, touchDeviceIndex);     % 터치 큐 생성
TouchQueueStart(touchDeviceIndex);              % 터치 이벤트 수집 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 터치 이벤트 전달을 시작할 터치 입력 장치 인덱스 | 필수 |

## 주의할 점

- `TouchQueueCreate`로 큐를 만든 직후에는 이벤트가 수집되지 않으므로, 실제 입력을 받기 전에 반드시 `TouchQueueStart`를 호출합니다.
- 수집이 시작되면 버퍼가 가득 차지 않도록 `TouchEventGet`이나 `TouchEventFlush`로 주기적으로 이벤트를 비우고, 사용하지 않을 때는 `TouchQueueStop`으로 중지합니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchQueueStart](https://psychtoolbox.org/docs/TouchQueueStart) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStop](TouchQueueStop.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventGet](TouchEventGet.md), [TouchEventFlush](TouchEventFlush.md)</sub>
