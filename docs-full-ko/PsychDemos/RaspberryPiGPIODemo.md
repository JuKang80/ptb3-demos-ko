# RaspberryPiGPIODemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/RaspberryPiGPIODemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [RaspberryPiGPIODemo — Raspberry Pi GPIO 입출력 기본 데모](../../docs/PsychDemos/RaspberryPiGPIODemo.md)

---

##### > Psychtoolbox > PsychDemos

`RaspberryPiGPIODemo` — RaspberryPi에서 GPIO의 기본 사용법을 보여 줍니다.

Pi의 GPIO에 대한 전체 접근을 시연합니다.

비루트(non-root) 사용자로 GPIO에 접근하려면 사용자 계정이 Unix 그룹 `'gpio'`의 구성원이어야 합니다. `PsychLinuxConfiguration`에 설정을 맡기면 사용자 계정을 이 그룹에 자동으로 추가해 줍니다. `'gpio'` 명령줄 유틸리티를 사용하면 비루트 권한의 코드가 직접 제어할 수 없는 GPIO 측면을 설정할 수 있으므로, 이 스크립트에서는 해당 보조 유틸리티를 호출하는 `system()` 구문이 여러 번 등장합니다. `RPiGPIOMex` MEX 파일이 동작하지 않는다면 필요한 `libwiringPi` 런타임 라이브러리를 제공하기 위해 `'wiringPi'` 패키지를 설치해야 합니다. RaspberryPi OS 11 이상에서는 `wiringPi`가 더 이상 기본 제공되지 않지만, 다음 링크에서 대체 Debian (`armhf`) 패키지를 찾을 수 있습니다:
[https://github.com/WiringPi/WiringPi/releases](https://github.com/WiringPi/WiringPi/releases)

이 데모는 RPi 2B의 두 LED(빨간색 전원 LED와 초록색 상태 LED)를 깜빡이고 번갈아 점등하여 디지털 입출력(digital i/o)을 보여 줍니다.

또한 커넥터의 실제 GPIO 핀인 Broadcom 핀 17에서 상승 에지(rising edge) 트리거를 효율적으로 대기하는 방법을 보여 줍니다. 커넥터에 실제로 스위치를 연결할 필요 없이 핀에 대한 외부 트리거 입력을 시뮬레이션하기 위해 내부 프로그래밍 가능 풀업(pullup) 및 풀다운(pulldown) 저항을 사용합니다.

`RPiGPIOMex` 파일은 PTB에 범용 I/O 드라이버가 도입되기 전까지 일단 작업을 진행할 수 있도록 만든 임시 방편(temporary stop-gap solution)에 불과하다는 점에 유의하십시오. `RPiGPIOMex`의 개발과 지원은 향후 중단될 수 있으며 심지어 배포판에서 제거될 수도 있습니다! 이에 대비해 계획을 세우고, 향후 더 나은 I/O 드라이버로 쉽게 전환할 수 있도록 M-파일 래퍼(wrapper)로 감싸 사용하는 것을 고려하십시오.

`RPiGPIOMex`에서 사용하는 모든 핀 번호는 커넥터의 물리 핀 번호나 `wiringPi` 핀 번호가 아니라 Broadcom GPIO 핀 번호입니다! 커넥터 핀과 Broadcom GPIO 핀 간의 깔끔한 변환 표는 [https://pinout.xyz](https://pinout.xyz) 웹사이트에서 확인할 수 있습니다. 터미널에서 `'pinout'` 명령을 실행해도 핀 매핑이 출력됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/RaspberryPiGPIODemo.m`
