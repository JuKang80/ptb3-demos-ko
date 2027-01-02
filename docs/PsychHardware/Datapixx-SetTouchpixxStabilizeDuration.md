# Datapixx('SetTouchpixxStabilizeDuration') — TOUCHPixx 좌표 안정화 시간 설정

> 📘 원문 번역본: [Datapixx('SetTouchpixxStabilizeDuration') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetTouchpixxStabilizeDuration.md)

`GetTouchpixxCoordinates`가 터치를 인식하기 전에 x·y 좌표가 안정 상태를 유지해야 하는 최소 시간(초)을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetTouchpixxStabilizeDuration', 0.01);   % 10ms 안정화 필터 적용
[x, y] = Datapixx('GetTouchpixxCoordinates');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `duration` | 터치 인식 전 x·y 좌표가 안정되어야 하는 시간 구간(초, 초기값 `0`=필터 없음, 보통 `0.01`) | 필수 |

## 주의할 점

- 손가락 등 부드러운 물체로 저항식 패널을 가볍게 터치할 때 생기는 x·y 좌표 지터를 줄이는 데 사용합니다.
- 이 설정은 `GetTouchpixxCoordinates` 반환값에만 적용되며, 터치 로깅(`ReadTouchpixxLog`) 데이터는 필터링되지 않습니다.
- 안정화는 소프트웨어로 처리되므로 안정화 구간 동안 `GetTouchpixxCoordinates`를 반복 호출해야 합니다. 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetTouchpixxStabilizeDuration](https://psychtoolbox.org/docs/Datapixx-SetTouchpixxStabilizeDuration) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
