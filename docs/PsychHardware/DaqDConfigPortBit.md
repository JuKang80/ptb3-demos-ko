# DaqDConfigPortBit — 디지털 포트 비트 방향 설정

- 원문: https://psychtoolbox.org/docs/DaqDConfigPortBit
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 제외)

`err = DaqDConfigPortBit(DeviceIndex, BitNumber, direction)` 형태로 써요(원문 시그니처는 잘려 표시돼요). USB-1608FS의 DIO 포트 방향을 입력 또는 출력으로 설정해요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 장치의 인터페이스 0에 해당하는 작은 정수예요. `BitNumber`는 0~7 범위이며 여러 포트를 한 번에 설정하려면 벡터로 줄 수 있어요. `direction`은 0=출력, 1=입력이고 스칼라거나 BitNumber와 같은 길이의 벡터여야 해요.

주의: USB-1208FS나 USB-1408FS에서는 테스트되지 않았고 아마 동작하지 않아요. USB-1608FS는 DIO 포트가 하나뿐이라 이 코드는 그 전제로 작성됐어요. 12·14비트 장치에서 돌리려면 포트 번호 입력을 추가해야 하며 예시는 DaqDConfigPort를 보라고 원문이 안내해요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDReadBit, DaqDWriteBit, DaqDConfigPort, DaqDIn, DaqDOut.

[역주] 제목은 USB-1608FS용이라고 하면서 DeviceIndex 설명은 "원하는 USB-1208FS 장치"라고 적혀 있어 서로 어긋나요.
