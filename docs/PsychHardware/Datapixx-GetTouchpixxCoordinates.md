# Datapixx('GetTouchpixxCoordinates') — TOUCHPixx 현재 터치 좌표 읽기

> 📘 원문 번역본: [Datapixx('GetTouchpixxCoordinates') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetTouchpixxCoordinates.md)

현재 TOUCHPixx 패널이 터치되고 있는 정규화된 `(x, y)` 좌표를 2원소 벡터로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
touchCoords = Datapixx('GetTouchpixxCoordinates');  % [x, y], 각 0~1 범위
isTouched = any(touchCoords > 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `coordinates` *(반환)* | 정규화된 `[x, y]` 터치 좌표(각 `0`~`1`, 미터치 시 `[0, 0]`) | — |

## 주의할 점

- 좌표 공간의 원점 `(0, 0)`은 터치 패널의 왼쪽 위 모서리이며, 현재 터치되지 않은 상태에서도 `(0, 0)`을 반환합니다.
- 터치 인식 전 최소 안정화 시간은 `SetTouchpixxStabilizeDuration`으로 설정하며, 실시간 좌표를 읽으려면 직전에 `RegWrRd`를 호출합니다(예제: `Touchpixx*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetTouchpixxCoordinates](https://psychtoolbox.org/docs/Datapixx-GetTouchpixxCoordinates) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('SetTouchpixxStabilizeDuration')](Datapixx-SetTouchpixxStabilizeDuration.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
