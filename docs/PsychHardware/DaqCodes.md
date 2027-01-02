# DaqCodes — Daq 모델별 USB HID 펌웨어 명령 코드표

> 📘 원문 번역본: [DaqCodes — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqCodes.md)

USB-1208FS, USB-1608FS, USB-1024LS의 저수준 USB HID 리포트 명령 코드(16진수·10진수)를 모델별로 정리한 개발자 참고 문서입니다.

## 자주 쓰는 예시

```matlab
% 일반 실험에서는 명령 코드를 직접 쓰지 않고 상위 Daq 함수를 호출합니다.
daqDevice = DaqFind;
DaqBlinkLED(daqDevice);      % USB-1208FS/1608FS: 0x40(64), USB-1024LS: 0x0b(11)
portData = DaqDIn(daqDevice); % 디지털 입력 읽기: 0x03(3)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(저수준 코드표)* | 1208FS/1608FS 공통: 디지털 `0x01`~`0x06`, 아날로그 입력 `0x10`~`0x13`, 카운터 `0x20`~`0x21`, 메모리 `0x30`~`0x31`, 제어 `0x40`~`0x46`, 프로그램 메모리 `0x50`~`0x55` | — |

## 주의할 점

- USB-1608FS는 아날로그 출력 포트가 없어 `0x14`~`0x16`(`DaqAOut*`) 명령이 없으며, 대신 비트 단위 디지털 명령 `0x02`(`DaqDConfigPortBit`), `0x05`(`DaqDReadBit`), `0x06`(`DaqDWriteBit`)을 제공합니다.
- USB-1024LS는 명령 체계가 크게 다르며(예: `DaqDConfigPort = 0x0d`, `DaqDOut = 0x01`, `DaqBlinkLED = 0x0b`), `reportId`가 항상 `0`이고 출력 리포트 길이가 정확히 8바이트여야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqCodes](https://psychtoolbox.org/docs/DaqCodes) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqCalls](DaqCalls.md), [DaqPins](DaqPins.md), [PsychHID](PsychHID.md)</sub>
