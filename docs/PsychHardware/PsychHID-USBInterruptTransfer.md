# PsychHID('USBInterruptTransfer') — USB 인터럽트 전송

- 원문: https://psychtoolbox.org/docs/PsychHID-USBInterruptTransfer
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
[countOrRecData] = PsychHID('USBInterruptTransfer', usbHandle, endPoint, length [, outData][, timeOutMSecs=10000])
```

동기식 USB 인터럽트(interrupt) 전송을 수행해요.

원하는 `endPoint`에 접근하려고 PsychHID('USBClaimInterface', usbHandle, interfaceId)를 먼저 호출해 다른 인터페이스 `interfaceId`를 점유하지 않으면, 이 전송을 가능하게 하려고 인터페이스 #0이 자동 점유돼요.

인(in) 전송 결과는 `countOrRecData`에 uint8() 행 벡터로 돌아와요. 실제로 받은 데이터 양은 요청한 `length`보다 적을 수 있어요. 아웃(out) 전송에서는 `countOrRecData`가 실제로 보낸 데이터 양을 알려줘요.

- `usbHandle`: 전송 대상 USB 장치의 핸들
- `endPoint`: USB 엔드포인트 주소. 비트 7이 설정돼 있으면 장치에서 호스트로의 인 전송을 요청하고, `countOrRecData`에는 장치에서 받은 최대 `length`바이트가 들어가요. 그렇지 않으면 호스트에서 장치로의 아웃 전송을 요청하고 `outData`를 장치로 보내요.
- `length`: 인 전송에서 돌려줄 데이터 양. 아웃 전송에서는 무시돼요.
- `outData`: 보낼 uint8() 데이터 벡터. 인 전송에서는 무시돼요.
- `timeOutMSecs`: 선택 인자로, 밀리초 단위 작업 타임아웃이에요. 기본값은 10000밀리초예요. 0이면 타임아웃 없이 전송 완료까지 무한정 기다려요.

## 같이 보기
OpenUSBDevice, USBClaimInterface, USBControlTransfer, USBBulkTransfer
