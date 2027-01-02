# PsychHID — USB HID 및 저수준 USB 장치 통신 드라이버

> 📘 원문 번역본: [PsychHID — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID.md)

USB HID 규격 장치(키보드, 마우스, 조이스틱, 데이터 수집 장치 등)와 `libusb-1.0` 기반 저수준 USB 전송(컨트롤·벌크·인터럽트)을 제어하는 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychHID                          % 전체 하위 명령 목록 출력
PsychHID('NumDevices?')           % 특정 하위 명령 도움말 조회
devices = PsychHID('Devices');    % 연결된 USB HID 장치 목록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 하위 명령(`'Devices'`, `'NumDevices'`, `'Elements'`, `'Collections'`, `'RawState'`, `'CalibratedState'`, `'KbCheck'`, `'KbQueue*'`, `'GetReport'`, `'SetReport'`, `'ReceiveReports'`, `'OpenUSBDevice'`, `'USBControlTransfer'`, `'USBBulkTransfer'`, `'USBInterruptTransfer'` 등) | 전체 하위 명령 목록 출력 |
| `varargin` | 장치 번호, 요소 번호, 리포트 데이터, USB 핸들 등 하위 명령별 인자 | 명령별 기본값 |

## 주의할 점

- 일반 키보드·게임패드 입력은 내부적으로 `PsychHID`를 호출하는 고수준 래퍼(`KbCheck`, `KbQueueCheck`, `Gamepad`)를 쓰는 편이 안전하고 간편합니다.
- 저수준 USB 전송에는 `libusb-1.0`(Linux 기본 포함, macOS `brew install libusb`, Windows `PsychContributed/x64/libusb-1.0.dll`)이 필요하며, Linux udev 권한이나 macOS 커널 드라이버 점유에 따라 접근이 제한될 수 있습니다.
- 동일 모델 장치가 여러 대 연결된 경우 `serialNumber`나 `locationID`로 구분하며, `PsychHID`가 응답하지 않으면 MATLAB을 재시작합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID](https://psychtoolbox.org/docs/PsychHID) · 확인: 2026-12-23 · 관련: [PsychHID('Devices')](PsychHID-Devices.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('OpenUSBDevice')](PsychHID-OpenUSBDevice.md), [KbCheck](../PsychBasic/KbCheck.md), [Gamepad](Gamepad.md), [DaqTest](../PsychTests/DaqTest.md), [PsychHardware](PsychHardware.md)</sub>
