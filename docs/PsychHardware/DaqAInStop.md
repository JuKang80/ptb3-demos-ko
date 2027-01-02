# DaqAInStop — 아날로그 입력 스캔 강제 중단

> 📘 원문 번역본: [DaqAInStop — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAInStop.md)

진행 중인 USB-1208FS 아날로그 입력 스캔을 즉시 중단시키는 저수준 명령 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqAInStop(daqDevice);  % 진행 중인 아날로그 입력 스캔 즉시 중단
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |

## 주의할 점

- `DaqAInScan`과 `DaqAInScanEnd`가 스캔 종료 시 자동으로 호출하므로, 일반적인 사용에서는 직접 부를 일이 거의 없습니다.
- 스크립트가 오류로 중단돼 스캔이 계속 돌고 있을 때 장치를 정리하는 용도로 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAInStop](https://psychtoolbox.org/docs/DaqAInStop) · 확인: 2026-12-23 · 관련: [DaqAInScan](DaqAInScan.md), [DaqAInScanEnd](DaqAInScanEnd.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md)</sub>
