# HatRightDown — 햇 스위치 오른쪽·아래 위치 상수

게임패드 햇(hat) 스위치의 오른쪽·아래(남동) 방향을 나타내는 상수 값을 반환합니다.

## 자주 쓰는 예시

```matlab
hatState = Gamepad('GetHat', 1, 1);
if hatState == HatRightDown
    disp('오른쪽 아래 방향 입력');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 햇 스위치 오른쪽·아래 위치에 대응하는 상수 | — |

## 주의할 점

- 실제 햇 스위치 입력은 `Gamepad('GetHat', gamepadIndex, hatIndex)`로 읽어 이 상수와 비교합니다.
- 함수 파일 위치는 `Psychtoolbox/PsychHardware/PsychGamepad/HatRightDown.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HatRightDown](https://psychtoolbox.org/docs/HatRightDown) · 확인: 2026-12-25 · 관련: [PsychGamepad](../PsychGamepad.md), [Gamepad](../Gamepad.md), [HatLeftDown](HatLeftDown.md), [HatLeftUp](HatLeftUp.md)</sub>
