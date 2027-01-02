# DaqAIn — 아날로그 입력 채널 전압 1회 읽기

> 📘 원문 번역본: [DaqAIn — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAIn.md)

USB-1208FS·USB-1608FS의 지정한 아날로그 입력 채널에서 현재 전압(V)을 1회 측정해 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
voltage = DaqAIn(daqDevice, 8, 0);        % USB-1208FS 단일 종단 입력 0번(±10V) 읽기
diffVolt = DaqAIn(daqDevice, 0, 2);       % USB-1208FS 차동 입력 0-1(±5V) 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `channel` | 측정 채널 번호(1208FS: `0`~`7` 차동, `8`~`15` 단일 종단 / 1608FS: `0`~`7` 단일 종단) | 필수 |
| `range` | 게인·전압 범위 코드 `0`~`7`(1208FS 차동: ±20V~±1V, 단일 종단은 항상 ±10V / 1608FS: ±10V~±0.3125V) | 필수 |
| `DoNotCalibrate` | USB-1608FS 전용; `1`이면 `DaqCalibrateAIn` 보정값 미적용(`0` 권장) | `0` |

## 주의할 점

- 데이터를 받지 못하면 `NaN`을 반환합니다.
- USB-1208FS의 단일 종단 측정(채널 `8`~`15`)은 전압 범위가 ±10V로 고정되어 `range` 값이 무시되며, `DoNotCalibrate`도 효과가 없습니다.
- USB-1608FS에서 일반 측정 시에는 `DoNotCalibrate`를 기본값 `0`으로 유지합니다(`1`은 보정 데이터 수집용).

---
<sub>출처: [psychtoolbox.org/docs/DaqAIn](https://psychtoolbox.org/docs/DaqAIn) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqAInScan](DaqAInScan.md), [DaqCalibrateAIn](DaqCalibrateAIn.md), [DaqALoadQueue](DaqALoadQueue.md), [DaqAOut](DaqAOut.md)</sub>
