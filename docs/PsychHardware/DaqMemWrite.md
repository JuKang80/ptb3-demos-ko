# DaqMemWrite — 비휘발성 메모리(EEPROM) 쓰기

- 원문: https://psychtoolbox.org/docs/DaqMemWrite
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`err=DaqMemWrite(DeviceIndex, ...)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명의 `address`·`data` 인자로 보아 뒤에 인자가 더 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS의 메모리에 써요. 장치의 비휘발성 EEPROM 메모리에 쓰며, 이 메모리에는 교정 계수, 시스템 정보, 사용자 데이터가 저장돼요. 0x000~0x07F 위치는 펌웨어용으로 예약돼 있어 쓸 수 없어요.

- `DeviceIndex`: `PsychHID('Devices')`가 돌려주는 배열에서 원하는 USB-1208FS 상자의 인터페이스 0에 해당하는 HID 장치의 인덱스인 작은 정수예요.
- `address`: 쓰기를 시작할 16비트 주소예요.
- `data`: 길이가 최대 59인 벡터로, 원소 하나가 바이트 하나예요.

같이 보기: DaqWriteCode, DaqMemRead, Daq, DaqTest, PsychHIDTest.
