# DaqDIn — 디지털 포트 읽기

- 원문: https://psychtoolbox.org/docs/DaqDIn
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`data = DaqDIn([DeviceIndex], [NumberOfPorts])` 형태로 써요. USB-1208FS의 디지털 포트를 읽으며, 반환값은 포트 핀에서 관측된 현재 상태예요. `data(1)`은 포트 A에서 읽은 8비트 값이고, `data(2)`는 포트 B에서 읽은 8비트 값이에요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. USB-1608FS는 포트가 하나뿐이라 의미 있는 반환값도 하나예요.

DAQ 장치가 하나만 연결돼 있으면 첫 번째 인자는 생략할 수 있지만, `DeviceIndex`를 지정하면 코드가 더 빨리 실행돼요. 두 번째 인자도 선택 사항이에요. 지정하지 않으면 소프트웨어가 장치 종류를 보고 1과 2 중 어느 값이어야 하는지 판단하려 해요. 원문은 명시적으로 지정하면 2.67GHz 프로세서를 단 듀얼 코어 Mac에서 호출당 약 1~2밀리초 빨라진다고 적어요.

USB-1024LS에는 포트가 세 개 있고 번호는 1이 포트 A, 4가 포트 B, 10이 포트 C예요. 포트 C 값 10은 하위 부분 8과 상위 부분 2의 합이에요. 포트 C의 하위·상위 부분을 두 번의 호출로 나눠 읽어야 할 수도 있어요. 원문은 포트 C의 상위·하위 부분을 따로 지정하지 않고 포트 C 전체를 입력으로 쓰는 구성이 잘 동작하는 것으로 검증됐다고 적어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDeviceIndex, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.

[역주] 원문에는 “dual core MacI with 2.67 GHz processors”라고 적혀 있어요. `MacI`는 문맥상 Mac을 가리키는 표기 오류로 보여요.
