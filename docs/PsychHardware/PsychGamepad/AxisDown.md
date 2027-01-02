# AxisDown — 수직 축 극단 아래 위치 상수

게임패드·조이스틱 수직 축이 가장 아래쪽 끝에 있을 때의 상수 `32767`을 반환합니다.

## 자주 쓰는 예시

```matlab
yAxis = Gamepad('GetAxis', 1, 2);
isDown = (yAxis == AxisDown);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 수직 축 극단 아래 위치 상수(`32767`) | — |

## 주의할 점

- 함수 파일 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/AxisDown.m`이며, `AxisMax`와 같은 값(`32767`)을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/AxisDown](https://psychtoolbox.org/docs/AxisDown) · 확인: 2026-12-25 · 관련: [PsychGamepad](../PsychGamepad.md), [Gamepad](../Gamepad.md), [AxisCenter](AxisCenter.md), [AxisMax](AxisMax.md)</sub>
