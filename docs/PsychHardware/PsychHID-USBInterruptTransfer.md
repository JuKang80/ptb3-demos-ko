# PsychHID('USBInterruptTransfer') — 동기식 USB 인터럽트 전송

> 📘 원문 번역본: [PsychHID('USBInterruptTransfer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-USBInterruptTransfer.md)

범용 USB 장치의 인터럽트(interrupt) 엔드포인트를 통해 동기식으로 데이터를 송신하거나 수신합니다.

## 자주 쓰는 예시

```matlab
recData = PsychHID('USBInterruptTransfer', usbHandle, hex2dec('81'), 8, [], 1000);
nSent = PsychHID('USBInterruptTransfer', usbHandle, hex2dec('01'), 0, uint8([1 0]), 1000);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usbHandle` | `PsychHID('OpenUSBDevice')`로 얻은 USB 장치 핸들 | 필수 |
| `endPoint` | USB 엔드포인트 주소(비트 7이 `1`이면 IN 수신, `0`이면 OUT 송신) | 필수 |
| `length` | IN 전송 시 수신할 최대 바이트 수(OUT 전송에서는 무시) | 필수 |
| `outData` | OUT 전송 시 보낼 `uint8` 데이터 벡터(IN 전송에서는 무시) | 생략 가능 |
| `timeOutMSecs` | 타임아웃(밀리초; `0`이면 완료까지 무기한 대기) | `10000` (ms) |
| `countOrRecData` *(반환)* | IN 전송은 수신된 `uint8` 행 벡터, OUT 전송은 실제 전송 바이트 수 | — |

## 주의할 점

- 미리 `PsychHID('USBClaimInterface')`로 다른 인터페이스를 점유하지 않으면 인터페이스 `#0`이 자동으로 점유됩니다.
- IN 전송에서 실제 수신 데이터 길이는 요청한 `length`보다 짧을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-USBInterruptTransfer](https://psychtoolbox.org/docs/PsychHID-USBInterruptTransfer) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('OpenUSBDevice')](PsychHID-OpenUSBDevice.md), [PsychHID('USBClaimInterface')](PsychHID-USBClaimInterface.md), [PsychHID('USBControlTransfer')](PsychHID-USBControlTransfer.md), [PsychHID('USBBulkTransfer')](PsychHID-USBBulkTransfer.md)</sub>
