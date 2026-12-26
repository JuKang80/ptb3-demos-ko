# Gamepad — USB 게임 컨트롤러 상태 읽기

- 원문: https://psychtoolbox.org/docs/Gamepad
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
result = Gamepad(command [,arg1] [,arg2])
```

Gamepad는 USB 게임 컨트롤러의 상태를 읽어요. 예전 이름은 JoyStick이었는데 USB HID(Human Interface Device) 용어에 맞춰 바뀌었어요. 내장 도움말이 있어 명령줄에 `Gamepad`만 입력하면 사용법을 볼 수 있어요.

## 성능 팁

초기화에 시간이 꽤 걸리므로 시행 루프에 들어가기 전, 스크립트 시작에서 한 번 호출해요. USB 장치를 꽂거나 빼거나 다시 꽂은 뒤에는 반드시 `Gamepad('Unplug')`나 `clear all`을 호출해야 다음 호출에서 바뀐 하드웨어 구성을 인식해요. 실제로는 `clear all`을 권하는데, `Gamepad('Unplug')`가 macOS가 아닌 시스템에서 안정적으로 동작하지 않기 때문이에요.

축·버튼·햇(hat) 상태를 조회하는 하위 함수는 실행 시간이 짧도록 최적화돼 있어 시간에 민감한 루프 부분에 적합해요. 버튼 수 조회 같은 나머지 함수는 최적화돼 있지 않으니 시간에 민감한 부분에서 호출하지 않아요. 아주 빠른 조회가 필요하면 'GetButtonRawMapping', 'GetAxisRawMapping', 'GetHatRawMapping' 도움말을 보라고 안내해요. 조금 불편하지만 매우 빠른 방식이에요.

## 운영체제별

- Linux/X11: Screen() MEX 파일과 그 마우스 조회 함수를 써요. 게임패드와 조이스틱은 축과 버튼이 더 많은 특수한 마우스·포인팅 장치로 취급돼요. 선택 사항인 조이스틱 드라이버를 설치하는 편이 좋고, evdev 드라이버도 적절한 설정이면 동작할 수 있어요. Ubuntu 20.04 LTS 이상에서는 `sudo apt install xserver-xorg-input-joystick` 명령이 동작한다고 해요. 버튼과 축의 매핑·동작, 조이스틱이 마우스로도 동작할지를 정하는 사용자 설정 파일도 설치하는 편이 좋고, 설치 안내가 든 예시 파일은 Psychtoolbox/PsychContributed 폴더의 "52-MyLinuxJoystick.conf"예요.
- macOS: PsychHID 함수를 써요. 키보드를 포함한 USB HID 장치에 범용 인터페이스를 제공해요.
- Windows: 아직 지원하지 않아요. Psychtoolbox/PsychContributed 하위 폴더의 WinJoystickMex()가 기능이 더 제한된 임시 대체재가 될 수 있어요.

## 같이 보기
PsychGamepad, PsychHID
