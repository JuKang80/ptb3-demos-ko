# PsychHID('USBControlTransfer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-USBControlTransfer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('USBControlTransfer') — USB 컨트롤 전송](../../docs/PsychHardware/PsychHID-USBControlTransfer.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[recData, count] = PsychHID('USBControlTransfer', usbHandle, bmRequestType, bRequest, wValue, wIndex, wLength [, outData][, timeOutMSecs=10000])
```

컨트롤 전송(control transfer)이라고도 불리는 제어 엔드포인트(control endpoint)를 통해 USB 장치와 통신합니다.

입력 전송(in-transfer)의 결과는 길이 `wLength`의 `uint8()` 행 벡터로 첫 번째 반환 인자 `recData`에 반환됩니다. 실제로 수신된 데이터 양은 `wLength`보다 적을 수 있으며, 두 번째 반환 인자 `count`로 반환됩니다. 따라서 단축된 입력 전송(shortened in-transfer)의 경우 `count`는 `wLength`(즉 `length(recData)`와 같은 `recData`의 길이)보다 작을 수 있습니다.

출력 전송(out-transfer)의 경우 `recData`는 존재하지 않으며, 대신 `count`가 첫 번째이자 유일한 반환 인자가 되어 장치로 실제 전송된 데이터 양을 보고합니다. 출력 전송 시 `outData`는 최소 `wLength`바이트 길이를 가진 `uint8()` 벡터여야 하며, 앞쪽 `wLength`바이트를 초과하는 모든 바이트는 무시됩니다. 어느 방향이든 실제로 전송된 바이트 수는 반환 인자 `count`로 반환됩니다.

엔드포인트(`2`) 또는 인터페이스(`1`)가 수신 대상인 컨트롤 전송, 즉 `ismember(bitand(bmRequestType, 0x1f), [1, 2])`인 경우에는 컨트롤 전송을 호출하기 전에 반드시 `PsychHID('USBClaimInterface', usbHandle, interface);`를 통해 해당 인터페이스(또는 해당 엔드포인트와 연결된 인터페이스)를 명시적으로 점유해야 합니다. 인터페이스 번호(`1`)나 엔드포인트 주소(`2`)는 `wIndex`에 지정됩니다. 이 규칙의 유일한 예외는 엔드포인트 0이거나 장치 자체와 같은 다른 대상을 향한 컨트롤 전송입니다.

- `usbHandle`: 제어할 USB 장치의 핸들입니다.
- `bmRequestType`: 요청 유형을 나타내는 8비트 비트마스크입니다. 비트 7이 설정되어 있으면 장치에서 호스트로의 입력 전송을 정의하며, `recData`에 장치로부터 수신한 최대 `wLength`바이트가 채워집니다. 그렇지 않으면 호스트에서 장치로의 전송을 정의하며, `outData`에서 최대 `wLength`바이트가 장치로 전송됩니다.
- `bRequest`: 8비트 범위의 요청 ID입니다.
- `wValue` 및 `wIndex`: 16비트 범위(`0`~`65535`)의 장치 및 요청별 고유 값입니다.
- `wLength`: 입력 전송 시 최대 반환 데이터 양, 또는 출력 전송 시 선택 인자인 `uint8` 벡터 `outData`에서 최대 전송할 데이터 양입니다. `outData`는 최소 `wLength` 값만큼의 요소를 가져야 합니다.
- `timeOutMSecs`: 작업에 대한 선택적 타임아웃(밀리초 단위)입니다. 기본값은 `10000`밀리초입니다. `0`을 지정하면 타임아웃 없이 무기한 대기합니다.

### 참고

`OpenUSBDevice`, `USBClaimInterface`, `USBBulkTransfer`, `USBInterruptTransfer`
