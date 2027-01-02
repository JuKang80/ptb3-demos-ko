# DaqCalibrateAIn — USB-1608FS 아날로그 입력 채널 자동 보정

> 📘 원문 번역본: [DaqCalibrateAIn — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqCalibrateAIn.md)

장치 내장 보정 출력 단자(17번 핀)의 기준 전압을 측정해 USB-1608FS 아날로그 입력 채널의 게인별 보정 데이터를 생성·저장하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqCalibrateAIn(daqDevice, 0);      % 채널 0 보정(1번 핀을 17번 보정 핀에 연결 후 실행)
DaqCalibrateAIn(daqDevice, 0:3);    % 여러 채널을 벡터로 지정해 순차 보정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceID` | Daq 장치 인덱스(생략 시 `DaqFind`로 단일 장치 자동 탐색) | `DaqFind` 결과 |
| `AnalogChannel` | 보정할 아날로그 입력 채널 번호 또는 벡터(`0`~`7`) | `0` |

## 주의할 점

- 실행 전에 보정할 아날로그 입력 핀을 17번 보정 출력 핀에 물리적으로 연결해야 합니다(채널 0→1번 핀, 채널 1→3번 핀, 채널 2→5번 핀 순).
- 주로 USB-1608FS용으로 작성되었으며, 저장된 보정값은 이후 `DaqAIn`과 `DaqAInScan`의 전압 환산에 자동 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqCalibrateAIn](https://psychtoolbox.org/docs/DaqCalibrateAIn) · 확인: 2026-12-23 · 관련: [DaqAIn](DaqAIn.md), [DaqAInScan](DaqAInScan.md), [DaqSetCal](DaqSetCal.md), [DaqPins](DaqPins.md), [DaqFind](DaqFind.md)</sub>
