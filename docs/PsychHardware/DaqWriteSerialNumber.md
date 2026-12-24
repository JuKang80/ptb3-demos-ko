# DaqWriteSerialNumber — 새 일련번호 쓰기

- 원문: https://psychtoolbox.org/docs/DaqWriteSerialNumber
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전체는 원문 페이지에서 잘려 있어 미확인)

`err=DaqWriteSerialNumber(DeviceIndex, ...)` — [역주] 원문 페이지의 구문 줄이 `(DeviceIndex`에서 잘려 있어요. 아래 설명으로 보아 일련번호 인자가 더 있는 것으로 읽히지만, 정확한 구문은 미확인으로 남겨요.

USB-1208FS에 새 일련번호(8자 문자열)를 써요. 일련번호는 8바이트로, 보통 ASCII 숫자나 16진수 자리예요(예: '00000001'). 새 일련번호는 프로그래밍되지만 하드웨어 리셋 전까지는 사용되지 않아요. 작성자가 아는 한 일련번호의 유일한 용도는 같은 컴퓨터에 연결된 여러 USB-1208FS 장치를 구분하는 거예요.

같이 보기: DaqWriteCode, Daq, DaqTest, PsychHIDTest.
