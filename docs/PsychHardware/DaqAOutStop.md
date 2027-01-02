# DaqAOutStop — 아날로그 출력 스캔 중단

> 📘 원문 번역본: [DaqAOutStop — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAOutStop.md)

진행 중인 USB-1208FS 아날로그 출력 스캔을 즉시 중단시키는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqAOutStop(daqDevice);  % 진행 중인 아날로그 출력 스캔 중단
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |

## 주의할 점

- USB-1608FS에는 아날로그 출력 기능이 없어 동작하지 않습니다.
- 아날로그 출력 파형 송출을 도중에 강제 종료하거나 오류 복구 시 장치를 정지 상태로 되돌릴 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAOutStop](https://psychtoolbox.org/docs/DaqAOutStop) · 확인: 2026-12-23 · 관련: [DaqAOutScan](DaqAOutScan.md), [DaqAOut](DaqAOut.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md)</sub>
