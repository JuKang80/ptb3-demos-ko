# PsychHID('USBInterruptTransfer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-USBInterruptTransfer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('USBInterruptTransfer') — 동기식 USB 인터럽트 전송](../../docs/PsychHardware/PsychHID-USBInterruptTransfer.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[countOrRecData] = PsychHID('USBInterruptTransfer', usbHandle, endPoint, length [, outData][, timeOutMSecs=10000])
```

동기식(synchronous) USB 인터럽트 전송(interrupt transfer)을 수행합니다.

원하는 `endPoint`에 접근하기 위해 `PsychHID('USBClaimInterface', usbHandle, interfaceId)`를 먼저 호출하여 다른 인터페이스 `interfaceId`를 점유하지 않았다면, 이 함수는 전송을 활성화하기 위해 자동으로 0번 인터페이스를 점유합니다.

입력 전송(in-transfer)의 결과는 `uint8()` 행 벡터 형태로 `countOrRecData`에 반환됩니다. 실제로 수신된 데이터 양은 요청한 `length`보다 적을 수 있습니다. 출력 전송(out-transfer)의 경우 `countOrRecData`는 실제로 전송된 데이터 양을 보고합니다.

- `usbHandle`: 전송을 수행할 대상 USB 장치의 핸들입니다.
- `endPoint`: USB 엔드포인트(end-point) 주소입니다. 비트 7이 설정되어 있으면 장치에서 호스트로의 입력 전송을 요청하며, `countOrRecData`에는 장치로부터 수신한 최대 `length`바이트가 담깁니다. 그렇지 않으면 호스트에서 장치로의 출력 전송을 요청하며 `outData`가 장치로 전송됩니다.
- `length`: 입력 전송 시 반환받을 데이터 양입니다. 출력 전송에서는 무시됩니다.
- `outData`: 전송할 `uint8()` 데이터 벡터입니다. 입력 전송에서는 무시됩니다.
- `timeOutMSecs`: 작업에 대한 선택적 타임아웃(밀리초 단위)입니다. 기본값은 `10000`밀리초입니다. `0`을 지정하면 타임아웃 없이 전송이 완료될 때까지 무기한 대기합니다.

### 참고

`OpenUSBDevice`, `USBClaimInterface`, `USBControlTransfer`, `USBBulkTransfer`
