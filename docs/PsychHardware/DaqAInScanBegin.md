# DaqAInScanBegin — 비차단 아날로그 입력 스캔 시작

> 📘 원문 번역본: [DaqAInScanBegin — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAInScanBegin.md)

아날로그 입력 연속 스캔을 시작만 하고 즉시 제어권을 돌려주어, 샘플링과 동시에 자극 제시 등 다른 작업을 수행할 수 있게 하는 래퍼 함수입니다.

## 자주 쓰는 예시

```matlab
scanOpts.FirstChannel = 0;  scanOpts.LastChannel = 1;
scanOpts.f = 500;           scanOpts.count = 1000;
scanParams = DaqAInScanBegin(daqDevice, scanOpts);      % 스캔 시작
% 루프 중 DaqAInScanContinue 반복 호출 후 DaqAInScanEnd로 데이터 수거
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `options` | `DaqAInScan`과 동일한 스캔 설정 구조체(`channel`/`FirstChannel`, `f`, `count` 등) | 필수 |

## 주의할 점

- 내부적으로 `options.begin = 1`, `options.continue = 0`, `options.end = 0`을 설정해 `DaqAInScan`을 호출합니다.
- 스캔 시작 후에는 버퍼 오버플로를 막기 위해 주기적으로 `DaqAInScanContinue`를 호출하고, 마지막에 `DaqAInScanEnd`로 최종 데이터를 받습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAInScanBegin](https://psychtoolbox.org/docs/DaqAInScanBegin) · 확인: 2026-12-23 · 관련: [DaqAInScan](DaqAInScan.md), [DaqAInScanContinue](DaqAInScanContinue.md), [DaqAInScanEnd](DaqAInScanEnd.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
