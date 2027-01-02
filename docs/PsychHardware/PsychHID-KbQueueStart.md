# PsychHID('KbQueueStart') — 입력 이벤트 큐 수집 시작

> 📘 원문 번역본: [PsychHID('KbQueueStart') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueStart.md)

`PsychHID('KbQueueCreate')`로 생성한 HID 입력 이벤트 큐에서 이벤트 기록을 시작합니다.

## 자주 쓰는 예시

```matlab
PsychHID('KbQueueCreate', deviceIndex);
PsychHID('KbQueueStart', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 수집을 시작할 HID 입력 장치 인덱스 | 기본 장치 큐 시작 |

## 주의할 점

- 반드시 `PsychHID('KbQueueCreate')`를 먼저 호출한 뒤 실행해야 하며, 수집을 멈출 때는 `PsychHID('KbQueueStop')`을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueStart](https://psychtoolbox.org/docs/PsychHID-KbQueueStart) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md)</sub>
