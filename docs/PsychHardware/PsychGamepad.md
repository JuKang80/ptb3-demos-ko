# PsychGamepad — 게임패드 함수 및 위치 상수 폴더 개요

> 📘 원문 번역본: [PsychGamepad — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychGamepad.md)

USB 게임 컨트롤러 입력을 읽는 `Gamepad` 함수와 아날로그 축(axis)·햇(hat) 스위치 방향 비교용 상수 함수들이 들어 있는 폴더입니다.

## 자주 쓰는 예시

```matlab
axisVal = Gamepad('GetAxis', 1, 1);
if axisVal == AxisLeft
    disp('왼쪽 끝 입력');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 입력 조회(`Gamepad`), 축 상수(`AxisCenter=0`, `AxisMin`/`AxisLeft`/`AxisUp=-32768`, `AxisMax`/`AxisRight`/`AxisDown=32767`), 햇 방향 상수(`HatCenter`, `HatUp`, `HatDown`, `HatLeft`, `HatRight`, 대각선 4종)로 구성 | — |

## 주의할 점

- 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/`이며, 실제 게임패드 상태 조회는 `Gamepad('GetButton')`·`Gamepad('GetAxis')`·`Gamepad('GetHat')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychGamepad](https://psychtoolbox.org/docs/PsychGamepad) · 확인: 2026-12-25 · 관련: [Gamepad](Gamepad.md), [GetGamepadIndices](GetGamepadIndices.md), [AxisCenter](PsychGamepad/AxisCenter.md), [HatLeftDown](PsychGamepad/HatLeftDown.md)</sub>
