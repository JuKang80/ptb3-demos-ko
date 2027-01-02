# PsychHID('USBClaimInterface') — USB 인터페이스 점유

> 📘 원문 번역본: [PsychHID('USBClaimInterface') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-USBClaimInterface.md)

저수준 USB 엔드포인트 전송을 수행할 수 있도록 지정한 USB 인터페이스를 점유(claim)합니다.

## 자주 쓰는 예시

```matlab
usbHandle = PsychHID('OpenUSBDevice', vendorID, deviceID);
PsychHID('USBClaimInterface', usbHandle, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usbHandle` | `PsychHID('OpenUSBDevice')`로 얻은 USB 장치 핸들 | 필수 |
| `interfaceId` | 점유할 USB 인터페이스의 `bInterfaceNumber` | 필수 |

## 주의할 점

- 해당 인터페이스에 이미 붙어 있는 OS 커널 드라이버를 분리(detach)하려는 시도를 수행합니다.
- 이 명령을 먼저 호출하지 않고 `USBBulkTransfer`나 `USBInterruptTransfer`를 실행하면 인터페이스 `0`이 자동으로 점유됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-USBClaimInterface](https://psychtoolbox.org/docs/PsychHID-USBClaimInterface) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('OpenUSBDevice')](PsychHID-OpenUSBDevice.md), [PsychHID('USBControlTransfer')](PsychHID-USBControlTransfer.md), [PsychHID('USBBulkTransfer')](PsychHID-USBBulkTransfer.md), [PsychHID('USBInterruptTransfer')](PsychHID-USBInterruptTransfer.md)</sub>
