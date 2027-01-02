# Datapixx('EnableTouchpixxLogContinuousMode') — TOUCHPixx 연속 로깅 켜기

> 📘 원문 번역본: [Datapixx('EnableTouchpixxLogContinuousMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableTouchpixxLogContinuousMode.md)

터치 패널을 누르고 있는 동안 위치 좌표와 타임태그를 200Hz 속도로 연속 기록하도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('EnableTouchpixx');
Datapixx('EnableTouchpixxLogContinuousMode');  % 터치 중 200Hz 연속 기록 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableTouchpixxLogContinuousMode'`만 전달 | — |

## 주의할 점

- 처음 터치 시점과 손을 뗀 시점만 기록하려면 `DisableTouchpixxLogContinuousMode`로 연속 모드를 끕니다.
- 로그를 실제로 수집하려면 `SetTouchpixxLog`와 `StartTouchpixxLog`를 함께 설정하고 `RegWrRd`를 호출합니다(예제: `Touchpixx*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableTouchpixxLogContinuousMode](https://psychtoolbox.org/docs/Datapixx-EnableTouchpixxLogContinuousMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('DisableTouchpixxLogContinuousMode')](Datapixx-DisableTouchpixxLogContinuousMode.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
