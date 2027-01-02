# AxisLeft — 수평 축 극단 왼쪽 위치 상수

게임패드·조이스틱 수평 축이 가장 왼쪽 끝에 있을 때의 상수 `-32768`을 반환합니다.

## 자주 쓰는 예시

```matlab
xAxis = Gamepad('GetAxis', 1, 1);
isLeft = (xAxis == AxisLeft);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 수평 축 극단 왼쪽 위치 상수(`-32768`) | — |

## 주의할 점

- 함수 파일 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/AxisLeft.m`이며, `AxisMin`과 같은 값(`-32768`)을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/AxisLeft](https://psychtoolbox.org/docs/AxisLeft) · 확인: 2026-12-25 · 관련: [PsychGamepad](../PsychGamepad.md), [Gamepad](../Gamepad.md), [AxisCenter](AxisCenter.md), [AxisMin](AxisMin.md)</sub>
