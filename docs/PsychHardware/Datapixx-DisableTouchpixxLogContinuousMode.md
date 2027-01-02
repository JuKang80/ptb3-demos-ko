# Datapixx('DisableTouchpixxLogContinuousMode') — TOUCHPixx 연속 로깅 모드 끄기

> 📘 원문 번역본: [Datapixx('DisableTouchpixxLogContinuousMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableTouchpixxLogContinuousMode.md)

TOUCHPixx 터치 로그가 드래그 중 연속 좌표를 모두 기록하지 않고, 처음 눌림(press)과 뗌(release) 이벤트만 반환하도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableTouchpixxLogContinuousMode');  % 눌림·뗌 이벤트만 기록
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableTouchpixxLogContinuousMode'`만 전달 | — |

## 주의할 점

- 단순 터치 선택 과제에서 로그 버퍼가 불필요하게 차는 것을 막고 반응 시점과 좌표만 깔끔하게 기록할 때 유용합니다.
- 터치 궤적 전체를 기록하려면 `EnableTouchpixxLogContinuousMode`를 사용하며, 관련 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableTouchpixxLogContinuousMode](https://psychtoolbox.org/docs/Datapixx-DisableTouchpixxLogContinuousMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixxLogContinuousMode')](Datapixx-EnableTouchpixxLogContinuousMode.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
