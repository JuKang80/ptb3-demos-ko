# DaqDeviceIndex — 연결된 Daq 장치 인덱스 목록 조회

> 📘 원문 번역본: [DaqDeviceIndex — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqDeviceIndex.md)

컴퓨터에 연결된 USB-1024LS, USB-1208FS, USB-1408FS, USB-1608FS 장치의 대표 인터페이스(인터페이스 0) 인덱스를 배열로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevices = DaqDeviceIndex;                        % 연결된 모든 Daq 장치 인덱스 조회
daqDevice = DaqDeviceIndex('USB-1208FS', 0);        % 특정 모델만 경고 없이 조회
if isempty(daqDevices), error('Daq 장치를 찾을 수 없습니다.'); end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceName` | 조회할 특정 Daq 장치 이름 문자열 | 연결된 모든 지원 Daq 조회 |
| `ShowInterfaceNumberWarning` | USB-1608FS 인터페이스 수 불일치 경고 표시 여부(`1`=표시, `0`=숨김) | `1` |

## 주의할 점

- USB-1208FS/1408FS는 HID 장치 4개(인터페이스 0~3), USB-1608FS는 7개로 열거되며, 모든 Daq 함수는 이 함수가 반환하는 인터페이스 0 인덱스를 입력으로 받습니다.
- macOS에서는 특히 여러 Daq 장치를 동시에 연결하거나 USB-1608FS를 열거할 때 불안정할 수 있으므로, 인식에 실패하면 `DaqReset`과 `clear PsychHID`를 실행한 뒤 다시 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqDeviceIndex](https://psychtoolbox.org/docs/DaqDeviceIndex) · 확인: 2026-12-23 · 관련: [DaqFind](DaqFind.md), [DaqReset](DaqReset.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqPins](DaqPins.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
