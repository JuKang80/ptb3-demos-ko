# DaqDConfigPort — 디지털 포트 입출력 방향 설정

> 📘 원문 번역본: [DaqDConfigPort — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDConfigPort.md)

USB Daq 장치의 디지털 입출력(DIO) 포트 전체를 출력(`0`) 또는 입력(`1`) 방향으로 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqDConfigPort(daqDevice, 0, 0);  % USB-1208FS 포트 A를 출력(0)으로 설정
DaqDConfigPort(daqDevice, 1, 1);  % USB-1208FS 포트 B를 입력(1)으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `port` | 포트 번호(1208FS: `0`=포트 A, `1`=포트 B / 1024LS: `1`=A, `4`=B, `10`=C / 1608FS: 무시됨) | 필수 |
| `direction` | 포트 방향(`0`=출력, `1`=입력) | 필수 |

## 주의할 점

- USB-1608FS는 DIO 포트가 하나뿐이므로 `port` 인자를 전달해도 자동으로 무시됩니다.
- USB-1024LS의 포트 C 번호 `10`은 하위 4비트(`8`)와 상위 4비트(`2`)를 합한 값이며, 포트 A·B 출력 및 포트 C 전체 입력 구성이 검증되어 있습니다.
- USB-1608FS에서 포트 내 개별 비트별로 방향을 지정하려면 `DaqDConfigPortBit`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDConfigPort](https://psychtoolbox.org/docs/DaqDConfigPort) · 확인: 2026-12-23 · 관련: [DaqDConfigPortBit](DaqDConfigPortBit.md), [DaqDIn](DaqDIn.md), [DaqDOut](DaqDOut.md), [Daq](Daq.md), [DaqPins](DaqPins.md)</sub>
