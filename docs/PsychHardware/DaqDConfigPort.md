# DaqDConfigPort — 디지털 포트 방향 설정

- 원문: https://psychtoolbox.org/docs/DaqDConfigPort
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

USB-1208FS의 디지털 포트를 설정해요. DIO 포트의 방향을 입력 또는 출력으로 정하는 명령이에요.

인자는 장치 인덱스(`DeviceIndex`), 포트(`port`), 방향(`direction`)으로 설명돼요. `DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. USB-1208FS에서는 `port` 0이 포트 A, 1이 포트 B이고, `direction` 0은 출력, 1은 입력이에요.

USB-1608FS는 포트가 하나뿐이라 두 번째 인자는 의미가 없어요. 인자를 세 개 전달해도 장치가 1608FS이면 두 번째 인자는 무시돼요.

USB-1024LS에는 포트가 세 개 있어요. 1은 포트 A, 4는 포트 B, 10은 포트 C예요. 포트 C 값 10은 하위 부분 8과 상위 부분 2의 합이에요. 원문은 포트 A나 B를 출력으로 쓰고 포트 C 전체를 입력으로 쓰는 구성이 잘 동작하는 것으로 검증됐다고 적어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHidTest.

[역주] 원문의 같이 보기에는 `PsychHidTest`라고 적혀 있어요. 다른 Daq 문서에서는 보통 `PsychHIDTest`로 표기하므로 대소문자 표기가 어긋난 것으로 보여요.
