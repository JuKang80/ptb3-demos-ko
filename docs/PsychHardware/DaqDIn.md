# DaqDIn — 디지털 포트 입력 상태 읽기

> 📘 원문 번역본: [DaqDIn — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDIn.md)

USB Daq 장치의 디지털 입출력(DIO) 포트 핀에서 현재 관측된 8비트 상태를 읽어 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
portData = DaqDIn(daqDevice, 2);   % USB-1208FS 포트 A(portData(1))·B(portData(2)) 읽기
portABits = bitget(portData(1), 1:8);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 단일 장치 자동 탐색 |
| `NumberOfPorts` | 읽을 포트 수(1208FS: `2`, 1608FS: `1`) | 장치 모델로 자동 판별 |

## 주의할 점

- 두 인자 모두 생략할 수 있지만, 루프 안에서 반복 호출할 때는 `DeviceIndex`와 `NumberOfPorts`를 명시하면 장치 조회 오버헤드를 줄여 호출당 약 1~2 ms 빨라집니다.
- USB-1208FS는 `[포트A, 포트B]` 2개 값을, 포트가 하나뿐인 USB-1608FS는 1개 값을 반환합니다.
- USB-1024LS에서는 포트 번호가 A=`1`, B=`4`, C=`10`(하위 `8` + 상위 `2`)이며, 포트 C 전체를 입력으로 읽는 구성이 검증되어 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDIn](https://psychtoolbox.org/docs/DaqDIn) · 확인: 2026-12-23 · 관련: [DaqDOut](DaqDOut.md), [DaqDConfigPort](DaqDConfigPort.md), [DaqDReadBit](DaqDReadBit.md), [Daq](Daq.md), [DaqFind](DaqFind.md)</sub>
