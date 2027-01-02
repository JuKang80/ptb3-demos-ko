# Gamepad — USB 게임패드·조이스틱 상태 읽기

> 📘 원문 번역본: [Gamepad — 원문 충실 번역](../../docs-full-ko/PsychHardware/Gamepad.md)

연결된 USB 게임 컨트롤러의 버튼, 아날로그 축(axis), 햇(hat) 스위치 상태를 조회합니다.

## 자주 쓰는 예시

```matlab
Gamepad                                     % 내장 사용법 전체 출력
numGamepads = Gamepad('GetNumGamepads');    % 스크립트 시작 시 초기화 겸 조회
isDown = Gamepad('GetButton', 1, 1);        % 1번 게임패드의 1번 버튼 상태
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령 문자열(`'GetNumGamepads'`, `'GetButton'`, `'GetAxis'`, `'GetHat'`, `'Unplug'` 등) | 생략 시 내장 도움말 출력 |
| `arg1`, `arg2` | 게임패드 인덱스, 버튼·축·햇 번호 등 하위 명령별 인자 | 명령별 기본값 |
| `result` *(반환)* | 조회한 버튼·축·햇 상태 또는 장치 정보 | — |

## 주의할 점

- 첫 호출 시 초기화 시간이 길므로 시행 루프에 들어가기 전에 미리 한 번 호출해 둡니다. 버튼·축·햇 조회는 고속 최적화되어 있지만 버튼 수 조회 등 정보 명령은 루프 안에서 호출하지 않습니다.
- USB 장치를 분리·재연결한 뒤에는 `clear all`(또는 macOS에서 `Gamepad('Unplug')`)을 호출해야 변경된 구성을 인식합니다.
- Linux/X11(`xserver-xorg-input-joystick` 및 `52-MyLinuxJoystick.conf` 권장)과 macOS(`PsychHID`)를 지원하며, Windows에서는 지원되지 않습니다(대안으로 `WinJoystickMex`).

---
<sub>출처: [psychtoolbox.org/docs/Gamepad](https://psychtoolbox.org/docs/Gamepad) · 확인: 2026-12-23 · 관련: [PsychGamepad](PsychGamepad.md), [PsychHID](PsychHID.md), [GetGamepadIndices](GetGamepadIndices.md), [Gamepad('Unplug')](Gamepad-Unplug.md)</sub>
