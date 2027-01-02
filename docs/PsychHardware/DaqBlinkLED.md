# DaqBlinkLED — Daq 장치 본체 LED 깜빡이기

> 📘 원문 번역본: [DaqBlinkLED — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqBlinkLED.md)

USB 데이터 수집 장치 본체의 LED를 깜빡여 연결 상태와 물리적 장치 위치를 육안으로 확인하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqBlinkLED(daqDevice);  % 선택한 Daq 장치의 본체 LED 깜빡이기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |

## 주의할 점

- USB-1208FS와 USB-1608FS에서 동일하게 동작하며, 여러 대의 Daq 장치가 연결됐을 때 각 인덱스가 어느 물리 장치인지 식별하는 데 유용합니다.
- USB-1024LS 지원 코드도 포함되어 있으나 모델에 따라 동작 여부를 사전 확인하는 것이 좋습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqBlinkLED](https://psychtoolbox.org/docs/DaqBlinkLED) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFind](DaqFind.md), [DaqDeviceIndex](DaqDeviceIndex.md), [DaqFunctions](DaqFunctions.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
