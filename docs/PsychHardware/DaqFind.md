# DaqFind — 단일 연결 Daq 장치 인덱스 자동 반환

> 📘 원문 번역본: [DaqFind — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqFind.md)

컴퓨터에 Daq 장치가 정확히 1대만 연결되어 있을 때 `PsychHID` 열거 목록에서 해당 장치의 인덱스를 찾아 반환하는 편의 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;                % 연결된 단일 Daq 장치 인덱스 자동 조회
DaqBlinkLED(daqDevice);             % 장치 LED를 깜빡여 연결 확인
voltage = DaqAIn(daqDevice, 8, 0);  % 아날로그 입력 0번 채널 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 현재 연결된 단일 Daq 장치 탐색 | — |
| `DeviceIndex` *(반환)* | 찾은 Daq 장치의 인터페이스 0 인덱스 정수 | — |

## 주의할 점

- 연결된 Daq 장치가 0대이거나 2대 이상이면 오류를 발생시키며, 다중 장치 환경에서는 `DaqDeviceIndex`로 원하는 인덱스를 직접 선택해야 합니다.
- 장치를 찾지 못하면 `PsychHID`를 초기화(`clear PsychHID`)한 뒤 다시 탐색할지 묻는 절차를 거쳐 재시도합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqFind](https://psychtoolbox.org/docs/DaqFind) · 확인: 2026-12-23 · 관련: [DaqDeviceIndex](DaqDeviceIndex.md), [DaqReset](DaqReset.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md)</sub>
