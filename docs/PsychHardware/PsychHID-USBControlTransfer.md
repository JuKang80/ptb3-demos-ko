# PsychHID('USBControlTransfer') — USB 컨트롤 전송

> 📘 원문 번역본: [PsychHID('USBControlTransfer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-USBControlTransfer.md)

USB 장치의 컨트롤 엔드포인트를 통해 제어 요청(control transfer)을 송신하거나 응답 데이터를 수신합니다.

## 자주 쓰는 예시

```matlab
[recData, nRead] = PsychHID('USBControlTransfer', usbHandle, hex2dec('C0'), 1, 0, 0, 8);
nSent = PsychHID('USBControlTransfer', usbHandle, hex2dec('40'), 2, 0, 0, 4, uint8([1 2 3 4]));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usbHandle` | 제어할 USB 장치 핸들 | 필수 |
| `bmRequestType` | 8비트 요청 유형 비트마스크(비트 7=`1`이면 IN, `0`이면 OUT) | 필수 |
| `bRequest` | 8비트 요청 ID | 필수 |
| `wValue`, `wIndex` | 16비트(`0`~`65535`) 장치·요청별 값 및 대상 인덱스 | 필수 |
| `wLength` | IN 수신 최대 바이트 수 또는 OUT 송신 바이트 수 | 필수 |
| `outData` | OUT 전송용 `uint8` 벡터(최소 `wLength`바이트 필요, 초과분 무시) | 생략 가능(IN 시) |
| `timeOutMSecs` | 타임아웃(밀리초; `0`이면 무기한 대기) | `10000` (ms) |
| `recData`, `count` *(반환)* | IN: 길이 `wLength`의 `uint8` 행 벡터와 실제 수신 바이트 수 `count` / OUT: 실제 전송 바이트 수 `count` 1개만 반환 | — |

## 주의할 점

- 수신자가 인터페이스(`1`)나 엔드포인트(`2`), 즉 `ismember(bitand(bmRequestType, hex2dec('1f')), [1, 2])`인 경우에는 호출 전에 `PsychHID('USBClaimInterface')`로 해당 인터페이스를 명시적으로 점유해야 합니다(엔드포인트 0이나 장치 자체 대상은 예외).
- IN 전송에서 실제로 수신된 바이트 수 `count`는 `wLength`보다 작을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-USBControlTransfer](https://psychtoolbox.org/docs/PsychHID-USBControlTransfer) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('OpenUSBDevice')](PsychHID-OpenUSBDevice.md), [PsychHID('USBClaimInterface')](PsychHID-USBClaimInterface.md), [PsychHID('USBBulkTransfer')](PsychHID-USBBulkTransfer.md), [PsychHID('USBInterruptTransfer')](PsychHID-USBInterruptTransfer.md)</sub>
