# DaqAInScanEnd — 비차단 아날로그 입력 스캔 종료 및 데이터 반환

> 📘 원문 번역본: [DaqAInScanEnd — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAInScanEnd.md)

`DaqAInScanBegin`과 `DaqAInScanContinue`로 진행하던 아날로그 입력 스캔을 마무리하고 전체 측정 데이터 행렬과 메타정보를 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
DaqAInScanContinue(daqDevice, scanOpts);                   % 남은 리포트 수거
[scanData, scanParams] = DaqAInScanEnd(daqDevice, scanOpts);  % 스캔 종료 및 결과 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `options` | `DaqAInScanBegin`에 넘겼던 것과 동일한 스캔 설정 구조체 | 필수 |

## 주의할 점

- 내부적으로 `options.begin = 0`, `options.continue = 0`, `options.end = 1`로 `DaqAInScan`을 호출하며, 종료 시 `DaqAInStop`도 자동으로 처리합니다.
- 반환값 `scanData`는 채널당 한 열인 `N×M` 행렬이며, `scanParams`에는 실제 샘플링 주파수(`fActual`)와 리포트 수신 시각(`times`)이 담깁니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAInScanEnd](https://psychtoolbox.org/docs/DaqAInScanEnd) · 확인: 2026-12-23 · 관련: [DaqAInScan](DaqAInScan.md), [DaqAInScanBegin](DaqAInScanBegin.md), [DaqAInScanContinue](DaqAInScanContinue.md), [DaqAInStop](DaqAInStop.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
