# DaqSetSync — SYNC 핀 마스터·슬레이브 동기화 설정

> 📘 원문 번역본: [DaqSetSync — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqSetSync.md)

여러 USB-1208FS 장치나 외부 클록(최대 50kHz TTL/CMOS)에 맞춰 아날로그 입력 스캔을 동시에 수행하도록 SYNC 핀의 입출력 모드를 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevices = DaqDeviceIndex;
DaqSetSync(daqDevices(1), 0);       % 첫 번째 장치를 동기화 마스터로 설정
DaqSetSync(daqDevices(2), 2);       % 두 번째 장치를 게이트 클록 슬레이브로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `type` | 동기화 모드(`0`=마스터, `1`=연속 클록 슬레이브, `2`=게이트 클록 슬레이브) | 필수 |

## 주의할 점

- 여러 USB-1208FS를 서로 동기화할 때는 모든 장치의 SYNC 핀을 연결한 뒤 한 대를 마스터(`0`), 나머지를 게이트 클록 슬레이브(`2`)로 설정하고 슬레이브에 먼저 `DaqAInScan`을 준비시킵니다.
- 연속 클록 슬레이브(`1`)는 스캔 준비에 동기화 펄스가 하나 더 필요하며, 장치가 스캔을 준비하는 도중 펄스가 유입되면 오동작할 수 있습니다.
- 외부 트리거를 함께 쓰려면 마스터 장치에 트리거 신호를 연결해 마스터 트리거 시점에 모든 장치가 동시에 샘플링을 시작하도록 구성합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqSetSync](https://psychtoolbox.org/docs/DaqSetSync) · 확인: 2026-12-23 · 관련: [DaqSetTrigger](DaqSetTrigger.md), [DaqGetStatus](DaqGetStatus.md), [DaqAInScan](DaqAInScan.md), [DaqPins](DaqPins.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
