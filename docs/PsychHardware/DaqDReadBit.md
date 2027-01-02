# DaqDReadBit — USB-1608FS 디지털 포트 개별 비트 읽기

> 📘 원문 번역본: [DaqDReadBit — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDReadBit.md)

USB-1608FS의 단일 DIO 포트에서 지정한 비트 번호의 현재 디지털 상태를 읽어 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqDConfigPortBit(daqDevice, 0:3, 1);          % 비트 0~3을 입력으로 설정
bitValues = DaqDReadBit(daqDevice, [0, 1, 2]); % 여러 비트 상태를 한 번에 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1608FS 장치(인터페이스 0) 인덱스 | 필수 |
| `BitNumber` | 읽을 비트 번호 정수(`0`~`7` 기준, 벡터 전달 시 여러 비트 동시 읽기) | 필수 |

## 주의할 점

- DIO 포트가 하나뿐인 USB-1608FS 전용 함수이며, USB-1208FS나 USB-1408FS에서는 동작하지 않습니다.
- USB-1208FS에서 디지털 입력을 읽을 때는 `DaqDIn`으로 8비트 포트 전체를 읽은 뒤 `bitget`으로 원하는 비트를 추출합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDReadBit](https://psychtoolbox.org/docs/DaqDReadBit) · 확인: 2026-12-23 · 관련: [DaqDWriteBit](DaqDWriteBit.md), [DaqDConfigPortBit](DaqDConfigPortBit.md), [DaqDIn](DaqDIn.md), [DaqDOut](DaqDOut.md), [Daq](Daq.md)</sub>
