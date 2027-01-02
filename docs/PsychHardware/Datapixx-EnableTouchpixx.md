# Datapixx('EnableTouchpixx') — TOUCHPixx 터치 패널 활성화

> 📘 원문 번역본: [Datapixx('EnableTouchpixx') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableTouchpixx.md)

TOUCHPixx 저항식 또는 정전식 터치 패널 하드웨어 하위 시스템을 켜서 터치 좌표 측정과 로깅을 시작할 수 있게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableTouchpixx', 0);  % 0=저항식(기본값), 1=정전식 터치 패널
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `touchPanelMode` | 터치 패널 유형 (`0`=저항식, `1`=정전식) | `0` |

## 주의할 점

- 컨트롤러가 5kHz보다 빠르게 패널을 폴링하며, 터치가 감지되면 `GetTouchpixxCoordinates`로 좌표를 읽고 압력이 해제되면 마지막 타임태그와 `(0, 0)` 좌표가 기록됩니다.
- 연속 로깅(`EnableTouchpixxLogContinuousMode`)을 켜면 누르는 동안 좌표와 타임태그가 200Hz로 기록됩니다.
- TOUCHPixx는 디지털 입력(DIN) 자원 일부를 공유하므로 TOUCHPixx 로깅과 DIN 로깅은 동시에 사용할 수 없습니다(예제: `Touchpixx*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableTouchpixx](https://psychtoolbox.org/docs/Datapixx-EnableTouchpixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableTouchpixx')](Datapixx-DisableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxStabilizeDuration')](Datapixx-SetTouchpixxStabilizeDuration.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
