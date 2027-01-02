# DaqDConfigPortBit — USB-1608FS 디지털 포트 개별 비트 방향 설정

> 📘 원문 번역본: [DaqDConfigPortBit — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDConfigPortBit.md)

USB-1608FS의 단일 DIO 포트에서 개별 비트(`0`~`7`)의 입출력 방향을 각각 출력(`0`) 또는 입력(`1`)으로 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqDConfigPortBit(daqDevice, 0:3, 0);          % 비트 0~3을 출력으로 설정
DaqDConfigPortBit(daqDevice, [4, 5], [1, 1]);  % 비트 4, 5를 입력으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1608FS 장치(인터페이스 0) 인덱스 | 필수 |
| `BitNumber` | 설정할 비트 번호(`0`~`7` 스칼라 또는 벡터) | 필수 |
| `direction` | 방향(`0`=출력, `1`=입력; 스칼라 또는 `BitNumber`와 같은 길이의 벡터) | 필수 |

## 주의할 점

- DIO 포트가 하나뿐인 USB-1608FS 전용 함수이며, USB-1208FS나 USB-1408FS에서는 동작하지 않습니다.
- USB-1208FS·USB-1024LS에서 포트 방향을 설정할 때는 `DaqDConfigPort`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDConfigPortBit](https://psychtoolbox.org/docs/DaqDConfigPortBit) · 확인: 2026-12-23 · 관련: [DaqDConfigPort](DaqDConfigPort.md), [DaqDReadBit](DaqDReadBit.md), [DaqDWriteBit](DaqDWriteBit.md), [DaqDIn](DaqDIn.md), [DaqDOut](DaqDOut.md)</sub>
