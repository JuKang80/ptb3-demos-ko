# DaqDWriteBit — USB-1608FS 디지털 포트 개별 비트 쓰기

> 📘 원문 번역본: [DaqDWriteBit — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDWriteBit.md)

USB-1608FS의 단일 디지털 입출력(DIO) 포트에서 지정한 비트 채널에 `0` 또는 `1` 상태를 출력하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqDConfigPortBit(daqDevice, 0:3, 0);               % 비트 0~3을 출력으로 설정
DaqDWriteBit(daqDevice, [0, 1, 2], [1, 0, 1]);      % 비트 0, 1, 2에 각각 값 출력
DaqDWriteBit(daqDevice, 0:3, 0);                    % 비트 0~3 모두 0으로 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1608FS 장치(인터페이스 0) 인덱스 | 필수 |
| `BitNumber` | 출력할 비트 번호 정수(`0`~`7`, 벡터 전달 시 여러 비트 동시 출력) | 필수 |
| `value` | 출력할 논리 값(`0` 또는 `1`, `BitNumber`와 같은 길이의 벡터 또는 스칼라) | 필수 |

## 주의할 점

- DIO 포트가 하나뿐인 USB-1608FS 전용 함수이며, USB-1208FS나 USB-1408FS에서는 동작하지 않습니다.
- 비트 `0`은 스크루 터미널 21번, 비트 `1`은 23번 순으로 홀수 터미널에 대응하며, 출력 전 `DaqDConfigPortBit`으로 해당 비트를 출력(`0`) 방향으로 설정해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDWriteBit](https://psychtoolbox.org/docs/DaqDWriteBit) · 확인: 2026-12-23 · 관련: [DaqDReadBit](DaqDReadBit.md), [DaqDConfigPortBit](DaqDConfigPortBit.md), [DaqDIn](DaqDIn.md), [DaqDOut](DaqDOut.md), [DaqPins](DaqPins.md), [Daq](Daq.md)</sub>
