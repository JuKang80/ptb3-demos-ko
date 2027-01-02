# DaqALoadQueue — 아날로그 입력 채널·게인 큐 설정

> 📘 원문 번역본: [DaqALoadQueue — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqALoadQueue.md)

USB-1208FS·USB-1608FS의 아날로그 입력 스캔에 사용할 채널 순서와 채널별 게인(전압 범위) 큐를 장치에 적재하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
channels = [0, 1, 8];         % USB-1208FS 차동 채널 0, 1 및 단일 종단 채널 0
ranges = [2, 3, 0];           % 채널별 게인 코드(0~7)
err = DaqALoadQueue(daqDevice, channels, ranges);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `channel` | 채널 번호 벡터(1208FS: 길이 1~8, 값 `0`~`7` 차동·`8`~`15` 단일 종단 / 1608FS: `0`~`7` 단일 종단) | 필수 |
| `range` | `channel`과 같은 길이의 게인 코드 벡터(`0`~`7`; 1208FS 차동 ±20V~±1V, 1608FS ±10V~±0.3125V) | 필수 |

## 주의할 점

- USB-1208FS의 단일 종단 채널(`8`~`15`)은 범위가 항상 ±10V로 고정되어 `range` 설정이 무시됩니다.
- USB-1608FS는 하드웨어상 8개 채널 전체 게인을 한꺼번에 적재해야 하며 임의 순서 스캔을 지원하지 않으므로, 중복 없는 채널 목록을 넘기되 가능하면 8개 채널 전체의 게인을 명시하는 것이 안전합니다.
- `DaqAInScan`은 기본적으로 스캔 직전에 `DaqALoadQueue`를 자동 호출합니다(`options.sendChannelRange = 1`).

---
<sub>출처: [psychtoolbox.org/docs/DaqALoadQueue](https://psychtoolbox.org/docs/DaqALoadQueue) · 확인: 2026-12-23 · 관련: [DaqAInScan](DaqAInScan.md), [DaqAInScanBegin](DaqAInScanBegin.md), [DaqAIn](DaqAIn.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md)</sub>
