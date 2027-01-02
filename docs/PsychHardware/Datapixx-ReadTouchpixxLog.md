# Datapixx('ReadTouchpixxLog') — TOUCHPixx 터치 로그 데이터 읽기

> 📘 원문 번역본: [Datapixx('ReadTouchpixxLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ReadTouchpixxLog.md)

Datapixx 내부 로그 버퍼에 기록된 TOUCHPixx 터치 좌표와 타임태그를 로컬 호스트로 올려받는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
[touchCoords, touchTimes, underflow] = Datapixx('ReadTouchpixxLog');
reactionTime = touchTimes - Datapixx('GetMarker');  % 자극 기준 반응 시간(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numFrames` | 읽어올 로그 프레임 수(`GetTouchpixxStatus`의 `newLogFrames` 이하) | 남은 로그 전부 반환 |
| `logCoords` *(반환)* | `2 × N` 정규화 터치 좌표 배열(각 `0`~`1`, 원점=좌상단, 해제 시 `[0; 0]`) | — |
| `logTimetags` *(반환)* | 각 터치·해제 시각의 행 벡터(전원 기준 배정밀도 초) | — |
| `underflow` *(반환)* | `newLogFrames`보다 많이 읽어 언더플로가 발생하면 `1` | — |

## 주의할 점

- 자극 시작 시점에 `SetMarker`를 호출해 두면 `logTimetags - Datapixx('GetMarker')`로 정밀한 반응 시간을 구할 수 있습니다.
- `newLogFrames`보다 많이 요청하면 `underflow`가 `1`이 되고 기록 데이터에 오류가 생기며 `GetTouchpixxStatus`의 `numLogUnderflows`가 증가합니다(예제: `Touchpixx*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ReadTouchpixxLog](https://psychtoolbox.org/docs/Datapixx-ReadTouchpixxLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('StartTouchpixxLog')](Datapixx-StartTouchpixxLog.md), [Datapixx('StopTouchpixxLog')](Datapixx-StopTouchpixxLog.md), [Datapixx('EnableTouchpixxLogContinuousMode')](Datapixx-EnableTouchpixxLogContinuousMode.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
