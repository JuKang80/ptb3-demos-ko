# DaqAOut — 아날로그 출력 채널 전압 설정

> 📘 원문 번역본: [DaqAOut — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAOut.md)

USB-1208FS의 아날로그 출력 채널(0 또는 1)에 `0`~`4.095 V` 범위의 직류 전압을 출력하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqAOut(daqDevice, 0, 0.5);  % 아날로그 출력 채널 0에 약 2.048 V 출력
err = DaqAOut(daqDevice, 0, 0.0);  % 출력 전압을 0 V로 복귀
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `channel` | 아날로그 출력 채널 번호(`0` 또는 `1`) | 필수 |
| `v` | 정규화 출력값(`0`~`1` 범위 → 실제 출력 `0`~`4.095 V`) | 필수 |

## 주의할 점

- USB-1608FS에는 아날로그 출력 포트가 없으므로 이 함수가 동작하지 않습니다.
- 연속 파형을 일정한 샘플링 속도로 출력하려면 `DaqAOutScan`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAOut](https://psychtoolbox.org/docs/DaqAOut) · 확인: 2026-12-23 · 관련: [DaqAOutScan](DaqAOutScan.md), [DaqAOutStop](DaqAOutStop.md), [DaqAIn](DaqAIn.md), [Daq](Daq.md), [DaqPins](DaqPins.md)</sub>
