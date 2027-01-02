# DaqDOut — 디지털 포트에 8비트 값 출력

> 📘 원문 번역본: [DaqDOut — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDOut.md)

출력 방향으로 설정된 USB Daq 장치의 디지털 입출력(DIO) 포트에 `0`~`255` 범위의 8비트 값을 쓰는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqDConfigPort(daqDevice, 0, 0);   % 포트 A를 출력으로 설정
DaqDOut(daqDevice, 0, 15);         % 포트 A 하위 4비트(00001111)를 High로 출력
DaqDOut(daqDevice, 0, 0);          % 포트 A 모든 비트 끄기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `port` | 출력 포트 번호(1208FS: `0`=포트 A, `1`=포트 B / 1024LS: `1`=A, `4`=B, `10`=C / 1608FS: 무시됨) | 필수 |
| `data` | 포트에 출력할 8비트 정수 값(`0`~`255`) | 필수 |

## 주의할 점

- 쓰기 전에 `DaqDConfigPort`로 해당 포트를 출력(`0`) 방향으로 먼저 설정해야 실제 핀 전압이 바뀝니다.
- USB-1608FS는 DIO 포트가 하나뿐이므로 `port` 인자는 전달해도 자동으로 무시됩니다.
- USB-1024LS에서 포트 C(`10`)는 하위(`8`)·상위(`2`)로 나뉘어 있어 상황에 따라 두 번 나눠 출력해야 할 수 있으며, 포트 A·B 출력 구성이 가장 안정적입니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDOut](https://psychtoolbox.org/docs/DaqDOut) · 확인: 2026-12-23 · 관련: [DaqDIn](DaqDIn.md), [DaqDConfigPort](DaqDConfigPort.md), [DaqDWriteBit](DaqDWriteBit.md), [Daq](Daq.md), [DaqPins](DaqPins.md)</sub>
