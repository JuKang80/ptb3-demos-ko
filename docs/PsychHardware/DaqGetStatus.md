# DaqGetStatus — 장치 상태 가져오기

- 원문: https://psychtoolbox.org/docs/DaqGetStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`status = DaqGetStatus(DeviceIndex)` 형태로 써요. USB-1208FS 장치 상태를 가져와요.

`status.master`가 0이면 동기 슬레이브, 1이면 동기 마스터예요. `status.rising`이 0이면 하강 에지에서 트리거하고, 1이면 상승 에지에서 트리거해요. `status.program`이 1이면 프로그램 메모리 업데이트 모드예요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.
