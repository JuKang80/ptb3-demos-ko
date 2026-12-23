# DaqAOutScan — 아날로그 출력 스캔

- 원문: https://psychtoolbox.org/docs/DaqAOutScan
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`params = DaqAOutScan(DeviceIndex, v, options)` 형태로 써요(원문 시그니처는 잘려 표시돼요). USB-1208FS에서 한 개 또는 두 개 채널에 샘플링된 아날로그 출력 전압 파형을 내보내요. `v`의 값(채널당 한 열)을 지정한 출력 채널 범위로 보내요.

`params.fActual`은 실제 샘플링 주파수(채널당 초당 샘플 수)로 요청한 `options.f`에 가능한 한 가깝고, `params.countActual`은 실제로 보낸 채널당 총 샘플 수예요. `params.start`는 첫 리포트(v 데이터)를 장치로 보낸 시점, `params.end`는 마지막 리포트를 보낸 시점이에요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요. `v`는 채널당 한 열인 행렬이고, 채널이 하나면 열·행 벡터 어느 쪽도 돼요. 각 값은 0~1 범위의 double이며 출력 전압 0~4.095 V를 만들어요.

`options.FirstChannel`(0~1)은 스캔 첫 채널, `options.LastChannel`(0~1)은 마지막 채널로 FirstChannel 이상이어야 해요. 옛 이름 lowChannel/highChannel은 폐기됐어요. `options.f`는 원하는 샘플링 주파수(채널당 초당 샘플 수)로 범위는 0.596/c ~ 10e6/c Hz이고 c는 스캔 채널 수예요. `options.trigger`가 1이면 외부 트리거를 써서, 적절한 트리거 에지가 감지될 때까지 기다렸다가 지정 속도로 샘플을 내보내기 시작해요. `options.getReports`는 1(기본값)이면 각 데이터 블록을 보내기 전에 USB-1208FS 리포트를 기다리고, 0이면 올바른 속도라고 여겨지는 간격으로 그냥 보내요. `options.print`는 1이면 진단 출력, 0(기본값)이면 꺼요.

제한(2005-04-17 기준 원문): 한 채널 최대 2000 sample/s, 두 채널 최대 200 sample/channel/s까지는 잘 동작해요. 그보다 빠르면 data underrun 오류가 나거나 PsychHID SetReport 호출이 영원히 멈춰 MATLAB을 종료해야 할 때가 있어요. 원문 저자는 원인을 모르겠고 Measurement Computing과 Apple에 도움을 구하는 중이라고 적었어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan.

[역주] 제한 문단의 "DaqAoutScan"은 대소문자가 본문 제목 DaqAOutScan과 다르고, "overcome this problems"는 문법 오류로 보여요.
