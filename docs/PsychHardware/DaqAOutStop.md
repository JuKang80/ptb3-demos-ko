# DaqAOutStop — 아날로그 출력 스캔 중단

- 원문: https://psychtoolbox.org/docs/DaqAOutStop
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`err = DaqAOutStop(DeviceIndex)` 형태로 써요. USB-1208FS의 아날로그 출력 스캔을 중단해요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqAOutScan, DaqTest, PsychHIDTest.
