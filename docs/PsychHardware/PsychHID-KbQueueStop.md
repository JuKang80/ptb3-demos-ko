# PsychHID('KbQueueStop') — 입력 이벤트 큐 수집 중단

> 📘 원문 번역본: [PsychHID('KbQueueStop') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueStop.md)

실행 중인 HID 입력 이벤트 큐의 이벤트 수집을 일시 중단합니다.

## 자주 쓰는 예시

```matlab
PsychHID('KbQueueStop', deviceIndex);
[pressed, firstPress] = PsychHID('KbQueueCheck', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 수집을 멈출 HID 입력 장치 인덱스 | 기본 장치 큐 중단 |

## 주의할 점

- 호출 전에 `PsychHID('KbQueueCreate')`로 큐가 생성되어 있어야 합니다.
- `KbQueueStop`은 이벤트 수집만 멈추며 큐 자체를 해제하지 않으므로, 다시 수집하려면 `KbQueueStart`, 완전히 정리하려면 `KbQueueRelease`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueStop](https://psychtoolbox.org/docs/PsychHID-KbQueueStop) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md)</sub>
