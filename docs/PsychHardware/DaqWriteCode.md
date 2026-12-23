# DaqWriteCode — 프로그램 메모리 쓰기

- 원문: https://psychtoolbox.org/docs/DaqWriteCode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`err=DaqWriteCode(DeviceIndex, ...)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명의 `address`·`data` 인자로 보아 뒤에 인자가 더 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS의 프로그램 메모리에 써요. 장치가 업데이트 모드에 있지 않으면 이 명령은 받아들여지지 않아요(`PrepareDownload` 참조). 새 hex 파일을 다운로드할 때 보통 쓰이므로, hex 파일에 나올 수 있는 메모리 범위를 지원해요.

주소 범위는 다음과 같아요.

- 0x000000~0x007AFF: FLASH 프로그램 메모리
- 0x200000~0x200007: ID 메모리(일련번호가 저장됨)
- 0x300000~0x30000F: CONFIG 메모리(프로세서 설정 데이터)
- 0xF00000~0xF03FFF: EEPROM 메모리

FLASH 프로그램 메모리에 쓸 때는 `length(data)`가 32여야 하고, 장치는 64바이트 경계에서 시작하는 연속 32바이트 덩어리로 데이터를 받아야 해요. 다른 종류의 메모리에 쓸 때는 `length(data)`가 최대 32까지 임의의 바이트 수일 수 있어요.

- `DeviceIndex`: `PsychHID('Devices')`가 돌려주는 배열에서 원하는 USB-1208FS 상자의 인터페이스 0에 해당하는 HID 장치의 인덱스인 작은 정수예요.
- `address`: 쓰기를 시작할 24비트 주소예요.
- `data`: 길이가 최대 32인 벡터로, 원소 하나가 바이트 하나예요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.

원문 말미의 개발자 메모(mpr, 2008-01-08) 요지: 이 함수가 실제로 프로그램 메모리를 쓰는지는 확실하지 않아요. 리눅스 쪽 소스 주석에 따르면 코드 이미지를 외부 SRAM에 올려둘 뿐이고, 플래시 메모리에 실제로 쓰려면 `UpdateCode` 호출이 뒤따라야 해요. `UpdateCode`의 명령 코드는 84인데 1208FS 목록에는 없었고, 1208과 1608의 차이인지 미확인이라고 해요. 검증용 `ReadChecksum`(명령 코드 82)도 함께 거론돼요.

[역주] 원문 본문은 `PrepareDownload`·`WriteCode`라고 쓰지만 실제 함수 이름은 `DaqPrepareDownload`·`DaqWriteCode`예요.
