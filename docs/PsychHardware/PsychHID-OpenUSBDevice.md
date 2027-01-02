# PsychHID('OpenUSBDevice') — 범용 USB 장치 열기

> 📘 원문 번역본: [PsychHID('OpenUSBDevice') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-OpenUSBDevice.md)

제조사 벤더 ID(`vendorID`)와 장치 ID(`deviceID`)로 범용 USB 장치를 열고 저수준 USB 전송용 핸들을 반환합니다.

## 자주 쓰는 예시

```matlab
isSupported = PsychHID('OpenUSBDevice', -1, -1);   % libusb-1 지원 여부 확인
usbHandle = PsychHID('OpenUSBDevice', hex2dec('09db'), hex2dec('0082'));
PsychHID('CloseUSBDevice', usbHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `vendorID` | 장치 제조사의 정수 벤더 ID(`-1`이면 `deviceID=-1`과 함께 지원 여부 조회) | 필수 |
| `deviceID` | 특정 모델의 정수 제품/장치 ID(`-1`이면 지원 여부 조회) | 필수 |
| `configurationId` | 설정할 USB 구성 ID(`-1`이면 구성 변경 건너뜀) | `0` |
| `usbHandle` *(반환)* | 열린 USB 장치 핸들(지원 조회 시 `1`=지원, `0`=미지원) | — |

## 주의할 점

- `configurationId` 변경은 해당 장치가 사용 중이 아니고 OS 커널 드라이버가 점유하지 않은 상태에서만 성공합니다.
- 저수준 USB 전송을 쓰려면 `libusb-1.0` 라이브러리가 설치되어 있어야 하며, 사용 후 `PsychHID('CloseUSBDevice', usbHandle)`로 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-OpenUSBDevice](https://psychtoolbox.org/docs/PsychHID-OpenUSBDevice) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('CloseUSBDevice')](PsychHID-CloseUSBDevice.md), [PsychHID('USBClaimInterface')](PsychHID-USBClaimInterface.md), [PsychHID('USBControlTransfer')](PsychHID-USBControlTransfer.md), [PsychHID('USBBulkTransfer')](PsychHID-USBBulkTransfer.md), [PsychHID('USBInterruptTransfer')](PsychHID-USBInterruptTransfer.md)</sub>
