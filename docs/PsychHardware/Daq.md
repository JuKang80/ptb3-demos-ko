# Daq — Measurement Computing USB 데이터 수집 장치 툴박스

> 📘 원문 번역본: [Daq — 원문 충실 번역](../../docs-full-ko/PsychHardware/Daq.md)

USB-1024LS, USB-1208FS, USB-1408FS, USB-1608FS 데이터 수집 장치의 아날로그·디지털 입출력과 카운터를 `PsychHID` 기반으로 제어하는 툴박스 개요입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;                             % 연결된 단일 Daq 장치 인덱스 찾기
voltage = DaqAIn(daqDevice, 8, 0);               % 단일 종단 아날로그 입력 0번 읽기
DaqDConfigPort(daqDevice, 0, 0);                 % 포트 A를 출력으로 설정
DaqDOut(daqDevice, 0, 255);                      % 포트 A 모든 비트를 High로 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 개요)* | 장치 조회(`DaqFind`, `DaqDeviceIndex`), 아날로그(`DaqAIn`, `DaqAOut`, `DaqAInScan`), 디지털(`DaqDIn`, `DaqDOut`) 함수군으로 구성 | — |

## 주의할 점

- USB 장치를 뽑았다 다시 꽂은 뒤 `PsychHID`가 응답하지 않으면 MATLAB 또는 Octave를 재시작해 통신을 복구합니다.
- Linux에서 관리자 권한 없이 장치를 쓰려면 `PsychLinuxConfiguration`을 한 번 실행한 뒤 USB를 재연결합니다.
- USB-1608FS는 아날로그 출력 포트가 없고 디지털 포트도 1개뿐인 등 USB-1208FS와 하드웨어 구성이 다르므로 모델별 지원 함수를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Daq](https://psychtoolbox.org/docs/Daq) · 확인: 2026-12-23 · 관련: [DaqFunctions](DaqFunctions.md), [DaqCalls](DaqCalls.md), [DaqCodes](DaqCodes.md), [DaqPins](DaqPins.md), [DaqFind](DaqFind.md), [DaqDeviceIndex](DaqDeviceIndex.md), [PsychHID](PsychHID.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
