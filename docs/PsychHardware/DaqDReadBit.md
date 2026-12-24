# DaqDReadBit — 디지털 포트 비트 읽기

- 원문: https://psychtoolbox.org/docs/DaqDReadBit
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 제외)

`BitValue = DaqDReadBit(DeviceIndex, BitNumber)` 형태로 써요. USB-1608FS의 디지털 포트 비트를 읽어요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1608FS 장치의 인터페이스 0에 해당하는 작은 정수예요. `BitNumber`는 읽을 비트를 지정하는 0~8 정수이고, 벡터로 주면 여러 비트를 한 번에 읽을 수 있어요.

주의: USB-1208FS나 USB-1408FS에서는 테스트되지 않았고 아마 동작하지 않아요. USB-1608FS는 DIO 포트가 하나뿐이라 이 코드는 그 전제로 작성됐어요. 1208FS·1408FS에서 돌리려면 SetReport 호출에 포트 번호(0 또는 1)를 BitNumber 앞에 추가해야 할 것으로 원문 저자가 추정해요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.

[역주] 원문 첫 설명은 "Write digital port. 출력으로 설정된 DIO 포트 비트에 데이터를 쓴다"고 돼 있어 읽기 함수인 제목·시그니처와 어긋나요. DaqDWriteBit 설명을 복사해 온 오류로 보여요. 또 BitNumber 범위가 0~8로 적혀 있는데 다른 비트 함수들은 0~7이라 확인이 필요해요(미확인).
