# DaqDOut — 디지털 포트 쓰기

- 원문: https://psychtoolbox.org/docs/DaqDOut
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

USB-1208FS의 디지털 포트에 데이터를 써요. 출력으로 설정된 DIO 포트 비트에 값을 쓰는 명령이에요.

인자는 장치 인덱스(`DeviceIndex`), 포트(`port`), 데이터(`data`)로 설명돼요. `DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. USB-1208FS에서는 `port` 0이 포트 A, 1이 포트 B이고, `data`는 0부터 255까지의 8비트 값이에요.

USB-1608FS는 DIO 포트가 하나뿐이라 두 번째 인자는 관련이 없고, 전달해도 무시돼요. 함수가 장치가 1608인지 확인해 그에 맞게 동작해요.

USB-1024LS에는 포트가 세 개 있고 번호는 1이 포트 A, 4가 포트 B, 10이 포트 C예요. 포트 C 값 10은 하위 부분 8과 상위 부분 2의 합이에요. 포트 C의 하위·상위 부분을 두 번의 호출로 나눠 설정해야 할 수도 있어요. 원문은 포트 A나 B를 출력으로 쓰는 구성이 잘 동작하는 것으로 검증됐다고 적어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.

[역주] 원문의 같이 보기 목록에는 이 문서 자신인 `DaqDOut`도 들어 있어요. 자기 참조로 보여요.
