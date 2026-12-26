# RaspberryPiGPIODemo — Raspberry Pi GPIO 기본 사용 데모

- 원문: https://psychtoolbox.org/docs/RaspberryPiGPIODemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 인자는 원문에 없어 미확인이에요.

Raspberry Pi의 GPIO 기본 사용을 보여 주는 PsychDemos 데모로, Pi GPIO에 대한 전체 접근을 시연해요. root가 아닌 사용자로 GPIO에 접근하려면 사용자 계정이 Unix 그룹 `gpio`의 멤버여야 해요. PsychLinuxConfiguration이 그 설정을 맡게 하면 계정을 추가해 줄 거예요. `gpio` 명령줄 유틸리티로는 root가 아닌 코드가 제어할 수 없는 GPIO 측면을 설정할 수 있어서, 이 스크립트에는 그 도우미 유틸리티를 부르는 system() 호출이 여러 개 보여요. RPiGPIOMex mex 파일이 동작하지 않으면 필요한 libwiringPi 런타임 라이브러리를 제공하는 `wiringPi` 패키지를 설치해야 해요. Raspberry Pi OS 11 이후에는 wiringPi가 더 이상 없지만, https://github.com/WiringPi/WiringPi/releases 에서 대체 Debian(armhf) 패키지를 찾을 수 있을 거예요.

데모는 RPi 2B의 두 LED(빨간 전원, 초록 상태)를 깜빡이거나 번갈아 켜서 디지털 입출력을 보여 줘요. 커넥터의 실제 GPIO 핀인 Broadcom 핀 17에서 상승 에지 트리거를 효율적으로 기다리는 방법도 보여 줘요. 커넥터에 실제로 스위치를 연결할 필요가 없도록, 내부 프로그래밍 가능 풀업·풀다운 저항을 써서 핀으로의 외부 트리거 입력을 흉내 내요.

RPiGPIOMex 파일은 PTB가 범용 입출력 드라이버를 갖출 때까지 일을 시작하게 해 주는 임시 방편일 뿐이에요. RPiGPIOMex의 개발과 지원은 미래의 어느 시점에 중단될 수 있고, 배포본에서 제거될 수도 있어요. 그에 맞게 계획하고, 미래의 더 나은 입출력 드라이버로 옮기기 쉽게 그 주위에 M-파일 래퍼를 쓰는 것도 고려하세요.

RPiGPIOMex에 쓰는 모든 핀 번호는 Broadcom GPIO 핀 번호이지, 커넥터 핀 번호나 wiringPi 핀 번호가 아니에요. 커넥터 핀과 Broadcom GPIO 핀 사이의 변환표는 https://pinout.xyz 에서 찾을 수 있어요. 터미널의 `pinout` 명령도 핀 매핑을 출력해요.

파일 위치는 `Psychtoolbox/PsychDemos/RaspberryPiGPIODemo.m`이에요.

[역주] PsychDemos 목록 페이지의 한 줄 설명에는 "Raspian GNU/Linux"로 적혀 있어 Raspbian의 오타로 보여요.
