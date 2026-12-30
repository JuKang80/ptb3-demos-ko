# TouchQueueRelease — 터치 큐 해제

> 📘 원문 번역본: [TouchQueueRelease — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchQueueRelease.md)

지정한 터치 입력 장치에 연결된 터치 큐를 해제해 자원을 반환합니다.

## 자주 쓰는 예시

```matlab
TouchQueueStop(touchDeviceIndex);               % 터치 이벤트 수집 중지
TouchQueueRelease(touchDeviceIndex);            % 터치 큐 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 터치 큐를 해제할 터치 입력 장치 인덱스 | 필수 |

## 주의할 점

- 실험 종료 시 `TouchQueueStop`으로 수집을 멈춘 뒤 `TouchQueueRelease`를 호출해 터치 큐를 정리합니다.
- `TouchQueueCreate`에서는 장치 식별 인자가 두 번째(`deviceNumber`)이지만, `TouchQueueRelease`는 `deviceIndex` 하나만 받습니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchQueueRelease](https://psychtoolbox.org/docs/TouchQueueRelease) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueStop](TouchQueueStop.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventGet](TouchEventGet.md), [TouchEventFlush](TouchEventFlush.md)</sub>
