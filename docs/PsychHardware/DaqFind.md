# DaqFind — 연결된 Daq 장치가 하나일 때 그 인덱스 반환

- 원문: https://psychtoolbox.org/docs/DaqFind
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`DeviceIndex = DaqFind` 형태로 써요. 여러 Daq 함수가 PsychHID 열거 목록에서 해당 Daq의 인덱스를 명시적으로 받지 않고도 실행될 수 있게 하는 함수예요. 연결된 장치가 하나일 때만 동작해요.

원문 이력에는 Daq를 찾지 못했을 때 두 번째 시도를 하는 선택지가 추가됐고, 이후 `clear` 뒤에도 장치를 찾지 못하는 경우의 오류 처리가 개선됐다고 적혀 있어요. 다만 현재 페이지의 사용법에는 두 번째 시도 선택지의 인자 형식이 적혀 있지 않아요.

[역주] 원문은 “Works iff there is one device”라고 썼어요. 여기서 `iff`는 오타가 아니라 “if and only if”, 즉 장치가 하나일 때만 동작한다는 뜻으로 읽혀요.

같이 보기: DaqDeviceIndex, DaqReset.
