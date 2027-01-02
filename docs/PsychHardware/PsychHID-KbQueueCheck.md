# PsychHID('KbQueueCheck') — 키보드 이벤트 큐 상태 확인

> 📘 원문 번역본: [PsychHID('KbQueueCheck') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueCheck.md)

지정한 HID 입력 장치의 이벤트 큐에 누적된 키·버튼 누름 및 뗌 기록을 확인합니다.

## 자주 쓰는 예시

```matlab
PsychHID('KbQueueCreate', deviceIndex);
PsychHID('KbQueueStart', deviceIndex);
[pressed, firstPress] = PsychHID('KbQueueCheck', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트 큐를 확인할 HID 입력 장치 인덱스 | 기본 장치 큐 확인 |
| `keyIsDown` *(반환)* | 키·버튼 눌림 이벤트 기록 여부 | — |
| `firstKeyPressTimes`, `firstKeyReleaseTimes` *(반환)* | 각 키의 첫 누름·뗌 타임스탬프 벡터 | — |
| `lastKeyPressTimes`, `lastKeyReleaseTimes` *(반환)* | 각 키의 마지막 누름·뗌 타임스탬프 벡터 | — |

## 주의할 점

- 호출 전에 반드시 `PsychHID('KbQueueCreate')`로 큐를 만들고 `PsychHID('KbQueueStart')`로 수집을 시작해야 이벤트가 기록됩니다.
- 개별 이벤트를 시간순 구조체로 꺼내려면 `PsychHID('KbQueueGetEvent')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueCheck](https://psychtoolbox.org/docs/PsychHID-KbQueueCheck) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md), [KbQueueCheck](../PsychBasic/KbQueueCheck.md)</sub>
