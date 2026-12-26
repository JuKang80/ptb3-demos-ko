# PsychHID('USBClaimInterface') — USB 인터페이스 점유

- 원문: https://psychtoolbox.org/docs/PsychHID-USBClaimInterface
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
PsychHID('USBClaimInterface', usbHandle, interfaceId)
```

USB 인터페이스를 점유(claim)해요.

이 함수는 인터페이스에 이미 붙어 있을 수 있는 커널 드라이버를 떼어내려고 시도해요. 이 함수로 특정 인터페이스를 먼저 점유하지 않은 상태에서 엔드포인트 데이터 전송(예: USBBulkTransfer나 USBInterruptTransfer)을 요청하면, 인터페이스 번호 0이 기본값으로 자동 점유돼요.

`usbHandle`은 인터페이스를 점유할 USB 장치의 핸들이에요. `interfaceId`는 점유할 인터페이스의 bInterfaceNumber예요.

## 같이 보기
OpenUSBDevice, USBControlTransfer, USBBulkTransfer, USBInterruptTransfer
