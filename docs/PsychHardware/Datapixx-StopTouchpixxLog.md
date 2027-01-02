# Datapixx('StopTouchpixxLog') — TOUCHPixx 터치 패널 활동 로깅 중지

> 📘 원문 번역본: [Datapixx('StopTouchpixxLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopTouchpixxLog.md)

실행 중인 TOUCHPixx 터치 패널 활동 로깅을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopTouchpixxLog');
Datapixx('RegWrRd');   % 하드웨어 터치 로깅 중지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- `SetTouchpixxLog`로 초기화한 뒤에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 반복 호출해 로깅을 제어할 수 있습니다.
- 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopTouchpixxLog](https://psychtoolbox.org/docs/Datapixx-StopTouchpixxLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('StartTouchpixxLog')](Datapixx-StartTouchpixxLog.md), [Datapixx('ReadTouchpixxLog')](Datapixx-ReadTouchpixxLog.md), [Datapixx('EnableTouchpixxLogContinuousMode')](Datapixx-EnableTouchpixxLogContinuousMode.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
