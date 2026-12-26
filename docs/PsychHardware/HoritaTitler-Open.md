# HoritaTitler('Open') — 시리얼 포트 연결 열기

- 원문: https://psychtoolbox.org/docs/HoritaTitler
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`HoritaTitler('Open' [, 'serialPort'][, 'HORITAaddress'])`

가장 먼저 호출해야 하는 명령이에요. HORITA와 통신하는 시리얼 포트를 초기화하고 열어요.

serialPort나 HORITAaddress를 생략하거나 비워 두면 기본 포트는 MS-Windows에서 'COM4', Apple macOS에서 '/dev/tty.KeySerial1', GNU/Linux에서 '/dev/ttyS0'예요.
[역주] 원문은 생략을 "ommitted"로 적었어요. 연결된 시리얼 포트 장치를 자동으로 찾는 데는 Psychtoolbox 함수 FindSerialPort()가 도움이 될 수 있어요. HORITAaddress의 기본값은 '02'예요.
