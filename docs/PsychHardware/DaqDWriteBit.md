# DaqDWriteBit — 디지털 포트 비트 쓰기

- 원문: https://psychtoolbox.org/docs/DaqDWriteBit
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 제외)

USB-1608FS의 디지털 포트에 비트를 써요. `DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1608FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

`BitNumber`는 0~7 범위이며 설정할 비트의 채널을 지정해요. 0은 스크루 터미널 21, 1은 스크루 터미널 23에 대응하는 식이에요. `value`는 0 또는 1이어야 해요. BitNumber를 벡터로 주면 여러 비트를 한 번에 쓸 수 있는데, 이때 value는 BitNumber와 같은 길이의 벡터거나, 지정한 모든 비트에 같은 값을 주는 스칼라여야 해요.

주의: USB-1208FS나 USB-1408FS에서는 테스트되지 않았고 아마 동작하지 않아요. USB-1608FS는 DIO 포트가 하나뿐이라 이 코드는 그 전제로 작성됐어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDConfigPortBit, DaqDReadBit, DaqDeviceIndex, DaqDIn, DaqDOut.

[역주] 원문 시그니처가 `err=DaqDReadBit(DeviceIndex...`로 적혀 있어 함수 이름이 DaqDWriteBit가 아닌 DaqDReadBit로 잘못 표기돼 있어요.
