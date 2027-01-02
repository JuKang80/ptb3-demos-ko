# PsychHID('KbQueueRelease') — 입력 이벤트 큐 자원 해제

> 📘 원문 번역본: [PsychHID('KbQueueRelease') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueRelease.md)

`PsychHID('KbQueueCreate')`로 할당한 입력 이벤트 큐와 관련 시스템 자원을 해제합니다.

## 자주 쓰는 예시

```matlab
PsychHID('KbQueueStop', deviceIndex);
PsychHID('KbQueueRelease', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 큐를 해제할 HID 입력 장치 인덱스 | 기본 장치 큐 해제 |

## 주의할 점

- 실험 종료나 `catch` 정리 블록에서 반드시 호출해 백그라운드 이벤트 수집 스레드와 버퍼 메모리를 정리합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueRelease](https://psychtoolbox.org/docs/PsychHID-KbQueueRelease) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md)</sub>
