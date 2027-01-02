# AxisMax — 게임패드 축 최댓값 상수

게임패드·조이스틱 아날로그 축이 가질 수 있는 최댓값 상수 `32767`을 반환합니다.

## 자주 쓰는 예시

```matlab
axisVal = Gamepad('GetAxis', 1, 1);
normalizedX = axisVal / AxisMax;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 아날로그 축 최댓값 상수(`32767`) | — |

## 주의할 점

- 함수 파일 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/AxisMax.m`이며, 최솟값은 `AxisMin`(`-32768`)입니다.

---
<sub>출처: [psychtoolbox.org/docs/AxisMax](https://psychtoolbox.org/docs/AxisMax) · 확인: 2026-12-25 · 관련: [PsychGamepad](../PsychGamepad.md), [Gamepad](../Gamepad.md), [AxisMin](AxisMin.md), [AxisCenter](AxisCenter.md)</sub>
