# DaqAInScanContinue — 아날로그 입력 스캔 계속

- 원문: https://psychtoolbox.org/docs/DaqAInScanContinue
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`[params, data] = DaqAInScanContinue(DeviceIndex, options)` 형태로 써요. 옵션을 "계속만 하고 시작·종료는 하지 않음"으로 설정해 DaqAInScan을 호출해요.

원하는 만큼 불러서 시스템에서 PsychHID로 리포트를 계속 옮길 수 있어요. 결국에는 DaqAInScanEnd를 불러 수집을 끝내고 남은 데이터를 전부 받아요.

이미 캡처된 데이터를 가져오려면 선택 플래그 `wantLiveData`를 1로 설정해요. 그러면 이미 받은 데이터를 선택 반환 인자 `data`로 돌려주고, 형식은 DaqAInScanEnd가 주는 것과 같아요.

[역주] 원문에 "aquisition"(acquisition의 오타) 표기가 있어요.

같이 보기: DaqAInScan, DaqAInScanBegin, DaqAInScanEnd, Daq, DaqPins, DaqTest, PsychHIDTest.
