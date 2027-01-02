# DaqReset — Daq 장치 리셋 및 통신 재수립

> 📘 원문 번역본: [DaqReset — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqReset.md)

USB Daq 장치나 HID 통신에 문제가 생겼을 때 장치를 다시 열거하고 리셋 명령을 보내 통신을 복구하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqReset(daqDevice);          % 장치 리셋 및 재열거
clear PsychHID;                     % 필요 시 PsychHID 캐시 추가 초기화
daqDevice = DaqFind;                % 새 장치 인덱스 다시 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | 리셋할 Daq 장치의 인터페이스 0 인덱스 | 필수 |
| `err` *(반환)* | HID 리포트 전송 결과 오류 구조체 | 반환 생략 가능 |

## 주의할 점

- 리셋 후에는 장치 인덱스가 바뀔 수 있으므로 `DaqFind` 또는 `DaqDeviceIndex`로 인덱스를 다시 얻어 사용합니다.
- USB-1208FS에서는 `clear PsychHID` 관련 문제가 생길 때 `DaqReset` 대신 USB 케이블을 재연결하고 MATLAB을 재시작하는 방법이 가장 확실합니다.
- USB-1608FS에서는 `DaqReset` 직후 `clear PsychHID`를 한 번 더 실행하면 케이블 재연결이나 MATLAB 재시작 없이 통신이 복구되는 경우가 많습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqReset](https://psychtoolbox.org/docs/DaqReset) · 확인: 2026-12-23 · 관련: [DaqFind](DaqFind.md), [DaqDeviceIndex](DaqDeviceIndex.md), [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqPins](DaqPins.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
