# DaqGetAll — 모든 아날로그·디지털 입력 일괄 읽기

> 📘 원문 번역본: [DaqGetAll — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqGetAll.md)

USB-1208FS의 모든 아날로그 입력 채널과 디지털 포트 A·B 상태를 한 번에 읽어 구조체로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
allData = DaqGetAll(daqDevice);     % 아날로그·디지털 입력 일괄 읽기
portA = allData.digital(1);         % 디지털 포트 A 값(0~255)
analogVals = allData.analog;        % 1×16 아날로그 입력 값 배열
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `data` *(반환)* | `analog`(1×16 아날로그 배열), `digital(1)`(포트 A, `0`~`255`), `digital(2)`(포트 B, `0`~`255`) 필드 구조체 | — |

## 주의할 점

- USB-1208FS용 함수이며, 하드웨어 구조가 다른 USB-1608FS에서는 지원되지 않습니다.
- 특정 아날로그 채널만 보정된 전압(V)으로 읽으려면 `DaqAIn`, 디지털 포트만 빠르게 읽으려면 `DaqDIn`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqGetAll](https://psychtoolbox.org/docs/DaqGetAll) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqAIn](DaqAIn.md), [DaqDIn](DaqDIn.md), [DaqPins](DaqPins.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
