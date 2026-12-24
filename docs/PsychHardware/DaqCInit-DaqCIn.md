# DaqCInit / DaqCIn — 카운터 초기화·읽기

- 원문: https://psychtoolbox.org/docs/DaqCInit , https://psychtoolbox.org/docs/DaqCIn
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 제외)

`err = DaqCInit(DeviceIndex)`는 USB-1208FS의 카운터를 0으로 초기화해요. `count = DaqCIn(DeviceIndex)`는 장치의 32비트 이벤트 카운터를 읽어요. 이 카운터는 장치 스크루 터미널의 CTR 핀에 연결된 외부 입력의 전이를 세고, `count`가 그 32비트 값이에요.

두 함수 모두 `DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.
