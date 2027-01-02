# DaqSetCal — CAL(보정) 기준 전압 출력 설정

> 📘 원문 번역본: [DaqSetCal — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqSetCal.md)

USB-1208FS·USB-1608FS의 보정 단자(CAL 핀)에서 출력할 기준 전압을 켜거나 단계별로 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqSetCal(daqDevice, 1);            % USB-1208FS: +2.5V 출력 (USB-1608FS: 0.625V)
DaqSetCal(daqDevice, 0);            % 보정 전압 출력 끄기(0V)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `on` | 출력 전압 코드(1208FS: `0`=0V, `1`=+2.5V / 1608FS: `0`=0V, `1`=0.625V, `2`=1.25V, `3`=2.5V, `4`=5V) | 필수 |

## 주의할 점

- CAL 단자 위치는 USB-1208FS가 16번 핀, USB-1608FS가 17번 핀입니다.
- USB-1608FS의 아날로그 입력 자동 교정을 수행할 때는 `DaqCalibrateAIn`과 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqSetCal](https://psychtoolbox.org/docs/DaqSetCal) · 확인: 2026-12-23 · 관련: [DaqCalibrateAIn](DaqCalibrateAIn.md), [DaqPins](DaqPins.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
