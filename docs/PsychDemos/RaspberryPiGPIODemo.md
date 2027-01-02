# RaspberryPiGPIODemo — Raspberry Pi GPIO 입출력 기본 데모

> 📘 원문 번역본: [RaspberryPiGPIODemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/RaspberryPiGPIODemo.md)

Raspberry Pi의 GPIO 전체 접근과 디지털 입출력 기본 사용법을 시연하는 데모입니다. RPi 2B의 빨간 전원·초록 상태 LED를 제어해 디지털 출력을 보여 주고, Broadcom 핀 17의 내부 풀업·풀다운 저항으로 외부 스위치 없이 상승 에지 트리거 대기를 시연합니다.

## 자주 쓰는 예시

```matlab
RaspberryPiGPIODemo;  % Raspberry Pi GPIO LED 제어 및 핀 17 상승 에지 트리거 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 Raspberry Pi GPIO 기본 데모 실행 | — |

## 주의할 점

- 비-root 사용자로 접근하려면 계정이 Unix `gpio` 그룹에 속해야 하며(`PsychLinuxConfiguration`으로 설정 가능), `RPiGPIOMex`가 동작하지 않으면 `libwiringPi`를 제공하는 `wiringPi` 패키지를 설치합니다(Raspberry Pi OS 11 이후는 [WiringPi GitHub 릴리스](https://github.com/WiringPi/WiringPi/releases)의 Debian armhf 패키지 참고).
- `RPiGPIOMex`에 전달하는 핀 번호는 커넥터 핀이나 wiringPi 번호가 아니라 **Broadcom GPIO 핀 번호**입니다(매핑은 [pinout.xyz](https://pinout.xyz) 또는 터미널 `pinout` 명령으로 확인).
- `RPiGPIOMex`는 범용 입출력 드라이버 도입 전의 임시 구현으로 향후 지원이 중단되거나 배포본에서 제거될 수 있으므로 M-파일 래퍼로 감싸 두는 것을 권장합니다. 파일 위치는 `Psychtoolbox/PsychDemos/RaspberryPiGPIODemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/RaspberryPiGPIODemo](https://psychtoolbox.org/docs/RaspberryPiGPIODemo) · 확인: 2026-12-26 · 관련: [IOPort](../PsychHardware/IOPort.md), [IsLinux](../PsychOneliners/IsLinux.md)</sub>
