# PsychHID('OpenUSBDevice') — 범용 USB 장치 열기

- 원문: https://psychtoolbox.org/docs/PsychHID-OpenUSBDevice
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
usbHandle = PsychHID('OpenUSBDevice', vendorID, deviceID [, configurationId=0])
```

`vendorID`와 `deviceID`로 지정한 범용 USB 장치를 열고 초기화하려고 시도해요. 성공하면 연 장치의 `usbHandle`을 돌려줘요.

`vendorID`와 `deviceID`는 숫자(정수) 값이어야 해요. 각각 장치 제조사의 공식 벤더 ID와 특정 모델의 장치 ID로 대상 장치를 식별해요.

선택 인자 `configurationId`는 USB 장치 구성을 지정한 값으로 설정해요. 기본값은 구성 0이에요. 구성 ID 변경은 장치가 아직 사용 중이 아니고 운영체제 장치 드라이버의 제어 아래 있지 않을 때만 가능해요. 값 -1을 주면 구성 변경을 건너뛰어요.

`supported = PsychHID('OpenUSBDevice', -1, -1);`로 호출하면 USB 저수준 지원 상태를 돌려줘요. 1은 지원, 0은 미지원이에요. 예를 들어 libusb-1 라이브러리가 없으면 미지원일 수 있어요.

## 같이 보기
CloseUSBDevice, USBControlTransfer, USBBulkTransfer, USBInterruptTransfer
