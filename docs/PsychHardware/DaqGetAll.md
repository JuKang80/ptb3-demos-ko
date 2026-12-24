# DaqGetAll — 모든 아날로그·디지털 입력 읽기

- 원문: https://psychtoolbox.org/docs/DaqGetAll
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`data = DaqGetAll(DeviceIndex)` 형태로 써요. USB-1208FS의 모든 아날로그 입력 채널과 디지털 I/O 값을 읽어 와요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. `data.analog`는 아날로그 입력 채널에서 읽은 값의 1x16 배열이고, `data.digital(1)`은 디지털 포트 A에서 읽은 값(0~255), `data.digital(2)`는 디지털 포트 B에서 읽은 값(0~255)이에요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.
