# DaqAInScanContinue — 진행 중인 아날로그 입력 스캔 데이터 수거

> 📘 원문 번역본: [DaqAInScanContinue — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAInScanContinue.md)

`DaqAInScanBegin`으로 시작한 스캔 도중 장치 FIFO에 쌓인 리포트를 `PsychHID` 버퍼로 옮기고, 필요 시 현재까지 수집된 데이터를 실시간으로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
scanOpts.wantLiveData = 1;  % 중간 수집 데이터를 즉시 반환받기
[scanParams, liveData] = DaqAInScanContinue(daqDevice, scanOpts);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `options` | `DaqAInScan` 설정 구조체(`wantLiveData = 1` 설정 시 지금까지 수집된 `data` 함께 반환) | 필수 |

## 주의할 점

- 내부적으로 `options.begin = 0`, `options.continue = 1`, `options.end = 0`으로 `DaqAInScan`을 호출합니다.
- 장시간 스캔이나 연속 모드(`count = Inf`)에서는 FIFO가 넘쳐 데이터가 손실되지 않도록 프레임 루프 등에서 주기적으로 호출하고, 마지막에는 `DaqAInScanEnd`로 종료합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAInScanContinue](https://psychtoolbox.org/docs/DaqAInScanContinue) · 확인: 2026-12-23 · 관련: [DaqAInScan](DaqAInScan.md), [DaqAInScanBegin](DaqAInScanBegin.md), [DaqAInScanEnd](DaqAInScanEnd.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
