# Gamepad — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Gamepad
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Gamepad — USB 게임패드·조이스틱 상태 읽기](../../docs/PsychHardware/Gamepad.md)

---

##### > Psychtoolbox > PsychHardware > PsychGamepad

```matlab
result = Gamepad(command [,arg1] [,arg2])
```

`Gamepad`는 모든 USB 게임 컨트롤러의 상태를 읽습니다. `Gamepad`는 이전에 `"JoyStick"`이라는 이름이었으나, USB 휴먼 인터페이스 장치(HID, Human Interface Device) 용어에 맞추기 위해 이름이 변경되었습니다.

`Gamepad`는 자체 도움말을 제공합니다. 사용법을 보려면 명령줄에 `"Gamepad"`만 단독으로 입력합니다.

### 성능 팁

`Gamepad` 초기화에는 상당한 시간이 걸리므로, 시행 루프(trial loop)에 진입하기 전에 스크립트 시작 부분에서 한 번 호출해야 합니다. USB 장치를 연결하거나 분리 또는 재연결한 뒤에는 다음 호출 시 `Gamepad`가 변경된 하드웨어 구성을 인식할 수 있도록 **반드시** `Gamepad('Unplug')` 또는 `clear all`을 호출해야 합니다. 실제로는 OSX가 아닌 시스템에서 `Gamepad('Unplug')`가 안정적으로 동작하지 않으므로 `clear all`을 사용하는 것이 권장됩니다.

축(axis), 버튼(button), 햇 스위치(hat) 상태를 조회하는 하위 함수들은 실행 시간이 짧도록 최적화되어 있어 시행 루프의 시간 민감 구간에서 사용하기에 적합합니다. 그 외의 모든 함수(예: 버튼 수 조회 등)는 최적화되어 있지 않으므로 루프의 시간 민감 구간에서는 호출하지 않는 것이 좋습니다.

초고속 조회가 필요하다면, 다소 불편하지만 장치 상태를 매우 빠르게 조회할 수 있는 `'GetButtonRawMapping'`, `'GetAxisRawMapping'`, `'GetHatRawMapping'`의 도움말을 확인합니다.

### LINUX

Linux/X11에서 `Gamepad()`는 `Screen()` mex 파일과 그 마우스 조회 함수를 사용합니다.

Linux에서는 게임패드와 조이스틱이 추가 축과 버튼이 여러 개 달린 특수한 유형의 마우스/포인팅 장치로 취급됩니다. 적절한 구성을 적용하면 `evdev` 드라이버로도 동작할 수 있지만, 선택적 조이스틱 드라이버를 설치하는 것이 좋습니다.

#### Ubuntu 20.04 LTS 이상에서는 다음 명령을 사용할 수 있습니다

```bash
sudo apt install xserver-xorg-input-joystick
```

또한 버튼과 축의 매핑 및 동작 방식, 그리고 조이스틱이 마우스로도 동작할지 여부를 사용자 지정하기 위해 커스텀 조이스틱 설정 파일을 설치하는 것이 좋습니다.

설치 안내가 포함된 예제 설정 파일은 `Psychtoolbox/PsychContributed` 폴더에 `"52-MyLinuxJoystick.conf"`라는 이름으로 제공됩니다.

### OSX

`GamePad`는 키보드를 포함한 USB HID 장치에 대한 범용 인터페이스를 제공하는 `PsychHID` 함수를 사용합니다.

### WIN

`Gamepad`는 아직 Windows에서 지원되지 않습니다. `Psychtoolbox/PsychContributed` 하위 폴더에 있는 `WinJoystickMex()`가 기능은 더 제한적이지만 임시 대체 수단으로 사용될 수 있습니다.

### 참고 항목

`PsychGamepad`, `PsychHID`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/PsychGamepad/Gamepad.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/PsychGamepad/Gamepad.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/PsychGamepad/Gamepad.m))
