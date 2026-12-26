# PsychHID — USB HID 장치 통신 개요

- 원문: https://psychtoolbox.org/docs/PsychHID
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
returnValues = PsychHID(subcommand, arg1 [, arg2] …)
```

PsychHID는 HID 규격을 따르는 USB 장치와 통신하는 MEX 파일이에요. 키보드·마우스·조이스틱이 대표적이고, 오디오 브레이크아웃 박스나 데이터 수집 장치도 HID 규격을 택한 경우가 있어요.

HID 규격이 아닌 USB 장치의 저수준 연산도 일부 지원해요. 현재 동기 USB 제어 전송, 인터럽트 전송, 벌크 전송이 가능하고, 이 연산에는 libusb-1.0을 써요. 저수준 접근 가능 여부와 설정 방법은 운영체제, 드라이버, 장치 종류에 따라 달라요. Linux에서는 적합한 udev.rules 파일이 있으면 대체로 잘 동작하고, macOS에서는 커널 드라이버가 장치를 독점 점유하고 있으면 접근이 어려워요. Windows에서는 장치 종류에 따라 다르며, libusb 1.0.26 기준 libusb HID 백엔드로 접근하는 USB-HID 장치는 USB 제어 전송을 지원하지 못해요.

PsychHID가 응답하지 않으면 MATLAB을 종료했다가 다시 시작해 보라고 안내해요.

## 추가 소프트웨어 요구 사항

저수준 장치 제어 백엔드로 libusb-1.0(LGPLv2+), USB-HID 접근 백엔드로 HIDAPI(BSD)를 써요. Linux와 Windows에서는 모든 하위 함수가 구현돼 있지는 않지만, USB-HID 저수준 접근과 USB 저수준 접근은 구현돼 있어요. Linux에서는 libusb-1이 표준 설치에 포함돼요. macOS에서는 저수준 USB 접근을 위해 libusb-1.0.dylib를 직접 설치해야 하며, 예로 Homebrew의 `brew install libusb`를 들어요. Windows에서는 Psychtoolbox/PsychContributed/x64 폴더에 든 libusb-1.0.dll을 써요.

## 도움말과 하위 명령

Screen처럼 내장 도움말이 있어요. MATLAB 명령줄에 `PsychHID`를 입력하면 하위 명령 목록이 나오고, 특정 명령은 뒤에 물음표를 붙여 확인해요.

주요 사용법은 NumDevices, NumElements, NumCollections, Devices, Elements, Collections, RawState, CalibratedState, KbCheck, GetReport, SetReport, OpenUSBDevice(vendorID, deviceID [, configurationId=0]), CloseUSBDevice, USBClaimInterface, USBControlTransfer(기본 timeOutMSecs=10000), USBBulkTransfer(기본 10000), USBInterruptTransfer(기본 10000)예요.

예로 `numberOfDevices = PsychHID('NumDevices')`는 컴퓨터에 연결된 USB HID 장치 수를 반환해요. 원문은 "Return the the number…"라고 적어요.
[역주] "the"가 두 번 겹친 원문 오타예요.

NumDevices 단독 공식 페이지는 2026-12-23 확인 시 404였어요. 이 개요의 사용법 예시를 정리한 별도 요약 문서(`PsychHID-NumDevices.md`)를 함께 참고할 수 있으며, 그 밖의 하위 명령 단독 페이지 존재 여부는 미확인이에요.

## 배경

Psychtoolbox-3에서는 사용자 입력을 받는 함수가 M 파일로 구현돼 모두 PsychHID를 호출해요. 예를 들어 Gamepad와 KbCheck가 그래요. 사용자 프로그램에서는 이런 전용 함수를 쓰는 편이 쉽고, PsychHID는 더 일반적이지만 복잡해요. 새 HID 입력·출력 장치를 붙일 때는 PsychHID로 접근할 수 있어요. 같은 종류의 장치 여럿은 serialNumber나 locationID로 구분해요.

원문은 macOS에서 Apple의 HID Utilities 라이브러리와 링크한다고 적으며 "Apples"라고 표기해요.
[역주] 소유격 아포스트로피가 빠진 표기로 보여요.

## 같이 보기
DaqTest, KbCheck, Gamepad, PsychHardware
