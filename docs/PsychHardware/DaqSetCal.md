# DaqSetCal — CAL(보정) 출력 설정

- 원문: https://psychtoolbox.org/docs/DaqSetCal
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`err=DaqSetCal(DeviceIndex, on)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명에 나오는 `on` 인자로 보아 두 번째 인자가 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS의 CAL 출력을 설정해요. `DeviceIndex`는 `PsychHID('Devices')`가 돌려주는 배열에서 원하는 USB-1208FS 상자의 인터페이스 0에 해당하는 HID 장치의 인덱스인 작은 정수예요.

- `on`이 1이면 켜짐(+2.5V), 0이면 꺼짐(0V)이에요.

USB-1608FS에서는 인자와 논리가 같지만 `on`이 더 많은 값을 가져 출력 전압을 다양하게 낼 수 있어요: 0→0V, 1→0.625V, 2→1.25V, 3→2.5V, 4→5V. 보정 단자는 USB-1608FS의 17번 핀이에요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqCalibrateAIn, DaqTest, PsychHIDTest.

[역주] 원문 같이 보기 목록에 빈 항목(`, ,`)이 있어요.
