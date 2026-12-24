# DaqCodes — Daq 장치별 명령 코드표

- 원문: https://psychtoolbox.org/docs/DaqCodes
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (명령 코드표 전체)

장치 모델별로 USB 명령 코드(16진수·10진수)를 정리한 표예요. 일반 사용자는 Daq 계열 함수를 쓰면 되고, 이 표는 저수준 구현을 볼 때 참고해요.

## USB-1208FS

- 아날로그: DaqAIn 0x10(16), DaqAInScan 0x11(17), DaqAInStop 0x12(18), DaqALoadQueue 0x13(19, 채널 게인 설정), DaqAOut 0x14(20), DaqAOutScan 0x15(21), DaqAOutStop 0x16(22)
- 디지털: DaqDConfigPort 0x01(1), DaqDIn 0x03(3), DaqDOut 0x04(4)
- 기타: DaqBlinkLED 0x40(64), DaqCInit 0x20(32), DaqCIn 0x21(33), DaqGetAll 0x46(70), DaqGetStatus 0x44(68), DaqReset 0x41(65), DaqSetCal 0x45(69), DaqSetSync 0x43(67), DaqSetTrigger 0x42(66)
- 메모리: DaqMemRead 0x30(48), DaqMemWrite 0x31(49), DaqReadCode 0x55(85), DaqPrepareDownload 0x50(80), DaqWriteCode 0x51(81), DaqWriteSerialNumber 0x53(83)

같이 보기: Daq, DaqFunctions, DaqPins.

## USB-1608FS

겹치는 코드는 1208FS와 같다고 가정해요. 다만 아날로그 출력 포트가 없어 보여서 DaqAOut·DaqAOutScan·DaqAOutStop에는 대응 코드가 없어요(20·21·22 없음).

- 디지털: DaqDConfigPort 0x01(1), DaqDConfigPortBit 0x02(2), DaqDIn 0x03(3), DaqDOut 0x04(4), DaqDReadBit 0x05(5), DaqDWriteBit 0x06(6)
- 아날로그 입력: DaqAIn 0x10(16), DaqAInScan 0x11(17), DaqAInStop 0x12(18), DaqALoadQueue 0x13(19, 채널/게인 큐 적재)
- 카운터·메모리: DaqCInit 0x20(32), DaqCIn 0x21(33), DaqMemRead 0x30(48), DaqMemWrite 0x31(49)
- 기타: DaqBlinkLED 0x40(64), DaqReset 0x41(65, USB 인터페이스 리셋), DaqSetTrigger 0x42(66), DaqSetSync 0x43(67, 동기 입출력 설정), DaqGetStatus 0x44(68), DaqSetCal 0x45(69, 교정 출력 설정), DaqGetAll 0x46(70)
- 프로그램 메모리: DaqPrepareDownload 0x50(80), DaqWriteCode 0x51(81), 0x52(82, 미작성 — 프로그램 메모리 체크섬 반환), DaqWriteSerialNumber 0x53(83), 0x54(84, 미작성 — 프로그램 메모리 갱신), DaqReadCode 0x55(85)

## USB-1024LS 등

1x08 계열과 상당히 달라요. reportId는 항상 0이어야 하고(인터럽트 엔드포인트 0 전송 사용), 그래서 출력 리포트는 항상 8바이트여야 해요(짧으면 패딩). 포트 C는 하위 포트와 상위 포트 두 개로 취급돼 처리가 조금 까다로울 수 있어요.

이 표는 Warren Jasper의 무료 libhid(GPL, 크로스플랫폼 HID 라이브러리)의 usb-1024LS.h/.c 코드와 명령 코드를 바탕으로 했고, 실제 장치로 테스트하지 않았다고 원문이 밝혀요(MK).

- DaqDConfigPort 0x0d(13, portid: portA=0x1, portB=0x4, portClow=0x8, portCHi=0x2), DaqDIn 0x03(3), DaqDOut 0x01(1)
- DaqDReadBit 0x02(2, 미작성), DaqDWriteBit 0x03(3, 미작성), DaqBlinkLED 0x0b(11), DaqReset 0x11(17, 미작성)
- DaqCInit 0x05(5), DaqCIn 0x04(4)
- DaqWriteCode 0x0a(10, 미작성), DaqReadCode 0x09(9, 미작성), DaqWriteSerialNumber 0x0c(12, 미작성)

[역주] 원문의 "must always by 8 bytes"는 be의 오타예요. 또 USB-1024LS 표에서 DaqDIn과 DaqDWriteBit가 둘 다 0x03으로 적혀 있는데, 어느 쪽이 맞는지는 미확인이에요.
