# DaqSetTrigger — 외부 트리거 설정

- 원문: https://psychtoolbox.org/docs/DaqSetTrigger
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`err=DaqSetTrigger(DeviceIndex, rising)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명의 `rising` 인자로 보아 두 번째 인자가 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS의 외부 트리거를 설정해요. 아날로그 입력용 외부 트리거가 논리 상승 에지(`rising`=1)나 하강 에지(`rising`=0) 중 어느 쪽에 반응할지 정하고, 트리거를 받으면 설정된 대로 아날로그 입력이 진행돼요. 이 기능을 쓰려면 DaqAInScan 명령에서 `options.trigger`가 1이어야 해요.

`DeviceIndex`는 `PsychHID('Devices')`가 돌려주는 배열에서 원하는 USB-1208FS 상자의 인터페이스 0에 해당하는 HID 장치의 인덱스인 작은 정수예요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest.
