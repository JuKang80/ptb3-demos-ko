# DaqBlinkLED — 장치 LED 깜빡이기

- 원문: https://psychtoolbox.org/docs/DaqBlinkLED
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`err = DaqBlinkLED(DeviceIndex)` 형태로 써요. USB-1208FS의 LED를 깜빡여요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

원문 이력에는 USB-1608FS에서도 변경 없이 동작하는 것을 테스트했다고 적혀 있어요. USB-1024LS 지원도 추가됐지만, 해당 이력 항목에는 테스트되지 않았다고 표시돼 있어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.
