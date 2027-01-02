# PsychHID — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID — USB HID 및 저수준 USB 장치 통신 드라이버](../../docs/PsychHardware/PsychHID.md)

---

##### Psychtoolbox > PsychHardware

```matlab
returnValues = PsychHID(subcommand, arg1 [, arg2] ...)
```

`PsychHID`는 HID 규격을 준수하는 모든 USB 장치와 통신하는 MEX 파일입니다. 범용 직렬 버스(USB, Universal Serial Bus)는 매우 널리 쓰이며, 휴먼 인터페이스 장치(HID, Human Interface Device) 클래스를 따르는 USB 장치도 많습니다. 대표적인 HID 장치는 키보드, 마우스, 조이스틱입니다. HID 클래스는 원래 이러한 장치를 위해 설계되었지만, 오디오 브레이크아웃 박스나 데이터 수집(DAQ) 장치처럼 특수한 입출력 장치 제조사들도 HID 규격을 따르는 방식을 채택해 왔습니다.

`PsychHID`는 HID 규격을 따르지 않는 USB 장치에 대해서도 일부 저수준(low-level) 작업을 지원합니다. 현재 동기식 USB 제어 전송(control transfer), 인터럽트 전송(interrupt transfer), 벌크 전송(bulk transfer)을 지원합니다. `PsychHID`는 이러한 작업에 `libusb-1.0`을 사용합니다. 저수준 접근의 가능 범위와 제약, 그리고 특정 USB 장치에 저수준 접근을 활성화하기 위해 필요한 설정 단계는 운영체제, 사용 가능한 운영체제 또는 서드파티(장치 제조사) 드라이버, 그리고 USB 장치의 구체적인 유형과 기능에 따라 달라집니다. 일반적으로 Linux에서는 해당 장치에 맞는 `udev.rules` 파일이 설치되어 있으면 무리 없이 동작합니다. macOS에서는 macOS 자체나 서드파티(예: USB 장치 제조사)가 해당 장치에 독점 사용을 위한 커널 드라이버를 연결하지 않은 경우 정상 동작합니다. 커널 드라이버가 이미 연결되어 있다면 여러 번거로운 조치와 우회 방법을 써야만 간신히 접근이 가능할 수 있습니다. 아래의 libusb FAQ를 참고하십시오.

https://github.com/libusb/libusb/wiki/FAQ#how-can-i-run-libusb-applications-under-mac-os-x-if-there-is-already-a-kernel-extension-installed-for-the-device-and-claim-exclusive-access

MS-Windows에서는 지원 기능이 장치의 구체적인 유형에 따라 달라집니다. 일부 장치는 별도 설정 없이 플러그 앤 플레이로 제한 없이 바로 동작하지만, 다른 장치는 제약이 있거나 전용 커널 드라이버를 설치해야 할 수 있습니다. 예를 들어, `libusb` HID 백엔드로 접근하는 USB-HID 장치는 `libusb` 버전 1.0.26 기준으로 USB 제어 전송을 지원하지 못합니다. 설정 방법은 아래 FAQ를 참고하십시오.

https://github.com/libusb/libusb/wiki/FAQ#How_to_use_libusb_under_Windows

**응답이 없나요?(NOT RESPONDING?)** `PsychHID`가 응답하지 않는다면 MATLAB을 종료한 뒤 다시 시작해 보십시오. 이 방법으로 정상 통신이 안정적으로 복구되는 것을 확인했습니다.

### 추가 소프트웨어 요구 사항

`PsychHID`는 저수준 장치 제어 백엔드로 무료/오픈소스 `libusb-1.0` 라이브러리(https://libusb.info)를 사용합니다. `libusb`는 `LGPLv2+` 라이선스로 배포됩니다. 또한 `PsychHID`는 USB-HID 접근 백엔드로 BSD 라이선스의 HIDAPI 라이브러리(https://www.signal11.us/oss/hidapi/)를 사용합니다.

Linux와 Windows에서는 일부 기능을 해당 시스템에서 더 낫거나 다른 방식으로 처리할 수 있으므로 `PsychHID`의 모든 하위 함수가 구현되어 있지는 않습니다. 다만 USB-HID 저수준 접근과 USB 저수준 접근은 구현되어 있습니다.

**Linux:** `libusb-1`은 표준 운영체제 설치에 포함되어 있으므로 별도로 할 작업이 없습니다.

**macOS:** 동기식 USB 제어 전송, 벌크 전송, 인터럽트 전송 등 저수준 USB 접근과 통신에 `PsychHID`를 사용하려면 시스템에 `libusb-1.0.dylib` 라이브러리를 직접 설치해야 합니다.

`libusb-1.0.dylib`을 구하는 좋은 방법 중 하나는 https://brew.sh 의 HomeBrew 패키지 관리자입니다. HomeBrew를 설정한 뒤 다음 명령으로 `libusb-1`을 설치할 수 있습니다.

```bash
brew install libusb
```

**MS-Windows:** `PsychHID`는 `Psychtoolbox/PsychContributed/x64` 폴더에 들어 있는 정상 동작 버전의 `libusb-1.0.dll`을 사용합니다. 이 라이브러리는 개발팀에서 자주 업데이트하지 않습니다. 더 최신 버전의 라이브러리는 공식 프로젝트 웹사이트(https://libusb.info -> Download 링크)나 Git 저장소 릴리스 섹션(https://github.com/libusb/libusb/releases)에서 내려받을 수 있습니다.

**도움말(HELP):** `Screen`과 마찬가지로 `PsychHID`에도 내장 도움말이 있습니다. `PsychHID` 하위 명령 목록을 보려면 MATLAB 명령 창에 `PsychHID`를 입력합니다.

```matlab
>> PsychHID
Usage:
numberOfDevices=PsychHID('NumDevices')
numberOfElements=PsychHID('NumElements',deviceNumber)
numberOfCollections=PsychHID('NumCollections',deviceNumber)
devices=PsychHID('Devices')
elements=PsychHID('Elements',deviceNumber)
collections=PsychHID('Collections',deviceNumber)
elementState=PsychHID('RawState',deviceNumber,elementNumber)
elementState=PsychHID('CalibratedState',deviceNumber,elementNumber)
[keyIsDown,secs,keyCode]=PsychHID('KbCheck',[deviceNumber])
[report,err]=PsychHID('GetReport',deviceNumber,reportType,reportID,reportBytes)
err=PsychHID('SetReport',deviceNumber,reportType,reportID,report)
usbHandle = PsychHID('OpenUSBDevice', vendorID, deviceID [, configurationId=0])
PsychHID('CloseUSBDevice' [, usbHandle])
PsychHID('USBClaimInterface', usbHandle, interfaceId)
[recData, count] = PsychHID('USBControlTransfer', usbHandle, bmRequestType, bRequest, wValue, wIndex, wLength [, outData][, timeOutMSecs=10000])
[countOrRecData] = PsychHID('USBBulkTransfer', usbHandle, endPoint, length [, outData][, timeOutMSecs=10000])
[countOrRecData] = PsychHID('USBInterruptTransfer', usbHandle, endPoint, length [, outData][, timeOutMSecs=10000])
```

특정 `PsychHID` 하위 명령의 도움말을 보려면 아래와 같이 하위 명령 뒤에 물음표(`?`)를 붙여 `PsychHID`를 호출합니다.

```matlab
>> PsychHID NumDevices?
  Usage:
  numberOfDevices=PsychHID('NumDevices')
  Return the the number of USB HID devices connected to your computer.
```

### 이력

OS9 및 Windows용 이전 Psychtoolbox에서는 사용자 입력을 받는 대부분의 함수가 장치별 MEX 파일로 구현되어 있었습니다. Psychtoolbox-3에서는 이들이 모두 `PsychHID`를 호출하는 M 파일로 바뀌어, 여러 종류의 입력 장치를 단 하나의 MEX 파일로 처리합니다. 예를 들어 `Gamepad`(이전 명칭 "Joystick")와 `KbCheck`는 내부적으로 `PsychHID`를 호출하는 M 함수입니다. 사용자 프로그램에서는 `PsychHID`를 직접 호출하는 것보다 `PsychHID`를 호출하는 이러한 전용 함수(이름만으로 용도가 드러나는 함수)를 사용하는 편이 더 쉽습니다. `PsychHID`는 더 범용적이지만 그만큼 복잡합니다. 그러나 HID 규격을 따르는 새로운 입출력 장치를 도입한 경우에는 `PsychHID`를 통해 해당 장치에 접근할 수 있습니다. `PsychHID`는 `serialNumber` 또는 `locationID`를 이용해 같은 종류의 여러 장치를 구분할 수 있습니다.

### 추가 기술 배경 정보

macOS용 `PsychHID`는 Apple의 HID Utilities 라이브러리와 링크됩니다. OS X에서 C 또는 Objective-C로 HID 장치를 프로그래밍하는 방법은 HID Utilities 프로젝트와 그 동반 프로젝트인 HID Explorer 및 관련 문서를 참고하십시오.

- https://developer.apple.com/samplecode/HID_Utilities_Source/HID_Utilities_Source.html
- https://developer.apple.com/samplecode/HID_Explorer/HID_Explorer.html
- https://developer.apple.com/samplecode/Hardware/idxHumanInterfaceDeviceForceFeedback-date.html

---

### 참고 항목

`DaqTest`, `KbCheck`, `Gamepad`, `PsychHardware`

### 경로

- 파일 경로: `Psychtoolbox/PsychHardware/PsychHID.m`
- [GitHub에서 최신 버전 가져오기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/PsychHID.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/PsychHID.m)
