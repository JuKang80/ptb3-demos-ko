# PsychHID('OpenUSBDevice') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-OpenUSBDevice
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('OpenUSBDevice') — 범용 USB 장치 열기](../../docs/PsychHardware/PsychHID-OpenUSBDevice.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
usbHandle = PsychHID('OpenUSBDevice', vendorID, deviceID [, configurationId=0])
```

`vendorID`와 `deviceID`로 지정한 범용 USB 장치를 열고 초기화를 시도합니다.
성공하면 열린 장치에 대한 핸들 `usbHandle`을 반환합니다.

`vendorID`와 `deviceID`는 대상 장치를 식별하는 숫자(정수) 값이어야 하며, 각각 장치 제조사의 공식 벤더 ID(vendor id)와 특정 장치 모델의 장치 ID(device id)를 나타냅니다.

`configurationId`(선택 인자): USB 장치의 구성(configuration)을 지정한 값으로 설정합니다. 기본값으로 구성 0이 선택됩니다. 구성 ID 변경은 장치가 아직 사용 중이 아니고 운영체제 장치 드라이버의 제어를 받고 있지 않을 때만 가능합니다. `-1`을 지정하면 구성 변경을 건너뜁니다.

`supported = PsychHID('OpenUSBDevice', -1, -1);`로 호출하면 USB 저수준 지원 상태를 반환합니다: `1` = 지원됨, `0` = 지원되지 않음(예: `libusb-1` 라이브러리 누락).

### 참고

`CloseUSBDevice`, `USBControlTransfer`, `USBBulkTransfer`, `USBInterruptTransfer`
