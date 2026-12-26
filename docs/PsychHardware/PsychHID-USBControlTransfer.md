# PsychHID('USBControlTransfer') — USB 컨트롤 전송

- 원문: https://psychtoolbox.org/docs/PsychHID-USBControlTransfer
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
[recData, count] = PsychHID('USBControlTransfer', usbHandle, bmRequestType, bRequest, wValue, wIndex, wLength [, outData][, timeOutMSecs=10000])
```

컨트롤 엔드포인트를 통해 USB 장치와 통신해요. 컨트롤 전송이라고도 해요.

인(in) 전송 결과는 첫 반환 인자 `recData`에 길이 `wLength`인 uint8() 행 벡터로 돌려줘요. 실제로 받은 데이터 양은 `wLength`보다 적을 수 있고 두 번째 반환 인자 `count`로 돌려줘요. 그래서 짧아진 인 전송에서는 `count`가 `wLength`(recData의 길이, 즉 length(recData)와 같아요)보다 적을 수 있어요.

아웃(out) 전송에서는 `recData`가 없고, 대신 `count`가 첫 번째이자 유일한 반환 인자가 돼 장치로 실제 보낸 데이터 양을 보고해요. 아웃 전송에서는 `outData`가 최소 `wLength` 바이트인 uint8() 벡터여야 하지만, 처음 `wLength` 바이트를 넘는 바이트는 모두 무시돼요.

어느 방향이든 실제로 전송된 바이트 수는 반환 인자 `count`로 돌려줘요.

[역주] 원문에 "transfered"(transferred의 오타), "explicitely"(explicitly의 오타)가 있어요.

엔드포인트(2)나 인터페이스(1)가 수신자인 컨트롤 전송, 즉 ismember(bitand(bmRequestType, 0x1f), [1, 2])인 경우에는 컨트롤 전송을 호출하기 전에 인터페이스(또는 엔드포인트에 연결된 인터페이스)를 PsychHID('USBClaimInterface', usbHandle, interface)로 명시적으로 claim해야 해요. 인터페이스 번호(1)나 엔드포인트 주소(2)는 `wIndex`에 지정해요. 이 규칙의 유일한 예외는 엔드포인트 0, 또는 장치 자체 같은 다른 대상으로의 컨트롤 전송이에요.

- `usbHandle`은 제어할 USB 장치의 핸들이에요.
- `bmRequestType`은 요청 종류로, 8비트 비트마스크예요. 비트 7이 설정되면 장치에서 호스트로의 인 전송을 정의하고 `recData`에 장치에서 받은 최대 `wLength` 바이트가 채워져요. 그렇지 않으면 호스트에서 장치로의 전송을 정의하고 `outData`에서 최대 `wLength` 바이트가 장치로 전송돼요.
- `bRequest`는 8비트 범위 요청 id예요.
- `wValue`와 `wIndex`는 0~65535의 16비트 범위에서 장치와 요청마다 다른 값이에요.
- `wLength`는 인 전송에서 돌려줄 최대 데이터 양, 또는 선택 인자 uint8 벡터 `outData`에서 보낼 최대 데이터 양이에요. `outData`는 최소 `wLength` 값만큼의 요소를 가져야 해요.
- `timeOutMSecs`는 작업의 선택 타임아웃으로 단위는 밀리초예요. 기본값은 10000밀리초예요. 0이면 타임아웃 없이 무기한 기다려요.

## 같이 보기
OpenUSBDevice, USBClaimInterface, USBBulkTransfer, USBInterruptTransfer
