# DaqAInScanBegin — 아날로그 입력 스캔 시작

- 원문: https://psychtoolbox.org/docs/DaqAInScanBegin
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`params = DaqAInScanBegin(DeviceIndex, options)` 형태로 써요. 옵션을 "시작만 하고 계속·종료는 하지 않음"으로 설정해 DaqAInScan을 호출해요.

이후 DaqAInScanContinue를 원하는 만큼 부르고, 마지막에 DaqAInScanEnd를 불러 데이터를 받아요. 원문 예시는 `options.FirstChannel`, `options.LastChannel`, `options.count`, `options.f`를 설정하고 Begin을 부른 뒤, 프레임마다 유용한 코드를 실행하며 Continue를 부르고, 마지막에 Continue를 한 번 더 부른 다음 End로 `[data, params]`를 받는 흐름이에요.

같이 보기: DaqAInScan, DaqAInScanContinue, DaqAInScanEnd, Daq, DaqPins, DaqTest, PsychHIDTest.
