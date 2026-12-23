# DaqMemRead — 설정 메모리(EEPROM) 읽기

- 원문: https://psychtoolbox.org/docs/DaqMemRead
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`[data, [errorstructure]]=DaqMemRead(DeviceIndex, address, bytes)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명의 `address`·`bytes` 인자로 보아 뒤에 인자가 더 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS의 메모리를 읽어요. 설정 메모리(EEPROM)에서 데이터를 읽으며, 메모리 전체를 읽을 수 있어요.

- `DeviceIndex`: `PsychHID('Devices')`가 돌려주는 배열에서 원하는 USB-1208FS 상자의 인터페이스 0에 해당하는 HID 장치의 인덱스인 작은 정수예요.
- `address`: 읽기를 시작할 16비트 주소예요.
- `bytes`: 읽을 바이트 수로, 최대 62까지예요.

이 함수가 부르는 여러 함수에서 오류가 날 수 있어 `errorstructure`는 벡터예요. 출력 인자를 두 개로 호출할 때만 반환돼요.

같이 보기: DaqWriteCode, DaqMemWrite, Daq, DaqTest, PsychHidTest.

[역주] 같이 보기의 "PsychHidTest"는 다른 문서들의 "PsychHIDTest"와 대소문자가 달라요.
