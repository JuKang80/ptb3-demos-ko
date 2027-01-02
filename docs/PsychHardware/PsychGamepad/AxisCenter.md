# AxisCenter — 게임패드 축 중앙 위치 상수

게임패드·조이스틱 아날로그 축이 중앙(중립) 위치에 있을 때의 상수 `0`을 반환합니다.

## 자주 쓰는 예시

```matlab
axisVal = Gamepad('GetAxis', 1, 1);
isCentered = (axisVal == AxisCenter);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 축 중앙 위치 상수(`0`) | — |

## 주의할 점

- 함수 파일 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/AxisCenter.m`이며, `Gamepad('GetAxis')` 반환값 비교에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/AxisCenter](https://psychtoolbox.org/docs/AxisCenter) · 확인: 2026-12-25 · 관련: [PsychGamepad](../PsychGamepad.md), [Gamepad](../Gamepad.md), [AxisMin](AxisMin.md), [AxisMax](AxisMax.md)</sub>
