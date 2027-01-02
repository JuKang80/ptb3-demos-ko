# Datapixx('StartTouchpixxLog') — TOUCHPixx 터치 패널 활동 로깅 시작

> 📘 원문 번역본: [Datapixx('StartTouchpixxLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartTouchpixxLog.md)

TOUCHPixx 터치 패널의 눌림·이동·해제 좌표와 타임태그를 로그 버퍼에 기록하기 시작합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetTouchpixxLog');     % 로그 버퍼 초기화
Datapixx('StartTouchpixxLog');   % 터치 로깅 시작 예약
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 컨트롤러가 5kHz 이상으로 패널을 폴링해 눌림 좌표·타임태그를 저장하고, 연속 로깅 시 200Hz로 후속 좌표를, 해제 시 `(0, 0)`을 기록합니다. 새 전이 수는 `GetTouchpixxStatus`의 `newLogFrames`로 확인합니다.
- 첫 `StartTouchpixxLog` 전에 반드시 `SetTouchpixxLog`로 로그를 초기화해야 하며, 이후에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 반복 호출할 수 있습니다.
- TOUCHPixx 로깅은 디지털 입력 자원을 공유하므로 디지털 입력 로깅(`StartDinLog`)과 동시에 사용할 수 없습니다. 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartTouchpixxLog](https://psychtoolbox.org/docs/Datapixx-StartTouchpixxLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('StopTouchpixxLog')](Datapixx-StopTouchpixxLog.md), [Datapixx('ReadTouchpixxLog')](Datapixx-ReadTouchpixxLog.md), [Datapixx('EnableTouchpixxLogContinuousMode')](Datapixx-EnableTouchpixxLogContinuousMode.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
