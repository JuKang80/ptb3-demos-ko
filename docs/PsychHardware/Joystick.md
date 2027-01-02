# Joystick — Gamepad로 이름이 바뀐 옛 입력 함수

> 📘 원문 번역본: [Joystick — 원문 충실 번역](../../docs-full-ko/PsychHardware/Joystick.md)

USB HID(Human Interface Device) 표준 용어에 맞춰 `Gamepad`로 이름이 변경된 구형 조이스틱·게임패드 입력 함수입니다.

## 자주 쓰는 예시

```matlab
numGamepads = Gamepad('GetNumGamepads');
isPressed = Gamepad('GetButton', 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(구형 함수 안내)* | 신규 코드에서는 `Joystick` 대신 `Gamepad` 함수와 하위 명령을 사용 | — |

## 주의할 점

- Psychtoolbox의 `PsychObsolete` 목록에서 구식(obsolete) 항목으로 분류됩니다.
- 게임패드·조이스틱 버튼과 축 입력은 `Gamepad` 및 `PsychGamepad` 문서를 참고해 작성합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychObsolete](https://psychtoolbox.org/docs/PsychObsolete) · 확인: 2026-12-26 · 관련: [Gamepad](Gamepad.md), [PsychGamepad](PsychGamepad.md), [GetGamepadIndices](GetGamepadIndices.md)</sub>
