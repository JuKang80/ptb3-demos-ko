# DaqAOut — 아날로그 출력 전압 쓰기

- 원문: https://psychtoolbox.org/docs/DaqAOut
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

USB-1208FS의 아날로그 출력이에요.

인자는 장치 인덱스(`DeviceIndex`), 채널(`channel`), 출력값(`v`)으로 설명돼요. `DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. `channel`은 0 또는 1이에요. `v`는 0부터 1까지의 값이며, 0부터 4.095V까지의 출력 전압을 만들어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAInScan, DaqAOutScan.
