# PsychHID('USBClaimInterface') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-USBClaimInterface
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('USBClaimInterface') — USB 인터페이스 점유](../../docs/PsychHardware/PsychHID-USBClaimInterface.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
PsychHID('USBClaimInterface', usbHandle, interfaceId)
```

USB 인터페이스를 점유(claim)합니다.

이 함수는 해당 인터페이스에 이미 연결되어 있을 수 있는 커널 드라이버를 분리(detach)하려고 시도합니다. 이 함수를 호출하여 특정 인터페이스를 점유하기 전에 엔드포인트에 대한 데이터 전송 작업(예: `USBBulkTransfer` 또는 `USBInterruptTransfer`)을 요청하면, 기본적으로 0번 인터페이스가 먼저 자동 점유됩니다.

- `usbHandle`: 인터페이스를 점유할 USB 장치의 핸들입니다.
- `interfaceId`: 점유할 인터페이스의 `bInterfaceNumber`입니다.

### 참고

`OpenUSBDevice`, `USBControlTransfer`, `USBBulkTransfer`, `USBInterruptTransfer`
