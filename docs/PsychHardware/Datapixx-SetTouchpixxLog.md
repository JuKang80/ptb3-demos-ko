# Datapixx('SetTouchpixxLog') — TOUCHPixx 터치 패널 로깅 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetTouchpixxLog
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetTouchpixxLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);`

TOUCHPixx 터치 패널 로깅을 설정해요. TOUCHPixx 컨트롤러는 패널 눌림을 기다리며 5kHz를 넘는 속도로 패널을 폴링해요. 패널 눌림이 감지되면 터치 타임태그가 x, y 좌표와 함께 로그 버퍼에 저장돼요. 연속 로깅이 켜져 있으면 이어지는 타임태그와 좌표가 200Hz로 기록돼요. 패널 압력이 풀리면 마지막 타임태그와 (0,0) 좌표가 기록돼요.

- `bufferBaseAddress`는 Datapixx 내부에서 기록된 데이터를 담을 RAM 버퍼의 시작 주소를 지정해요. `StartTouchpixxLog`를 호출한 뒤 이 주소에서 `ReadTouchpixxLog`로 기록된 데이터를 올려받아요.
- `numBufferFrames`는 Datapixx RAM 안 로그 버퍼의 원하는 크기를 지정해요. 이 버퍼는 원형이라, `ReadTouchpixxLog`를 연속으로 호출하는 사이에 기록되는 전이를 전부 담을 만큼 커야 해요. `GetTouchpixxStatus`가 반환하는 `newLogFrames`는 마지막 `ReadTouchpixxLog` 호출 이후 기록된 전이 수예요.

첫 `StartTouchpixxLog` 호출 앞에는 로그를 초기화하고 비우는 `SetTouchpixxLog` 호출이 있어야 해요.

[역주] 원문은 "must be preceeded"라고 적었는데, preceded(선행되다)의 오타예요.

`SetTouchpixxLog`를 한 번 호출한 뒤에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 여러 번 호출해 로깅을 켜고 끌 수 있어요.

TOUCHPixx 하위 시스템은 디지털 입력 자원의 일부를 써요. 특히 TOUCHPixx 로깅은 디지털 입력 로깅과 동시에 쓸 수 없어요.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `EnableTouchpixx`, `GetTouchpixxCoordinates`, `StartTouchpixxLog`, `StopTouchpixxLog`, `ReadTouchpixxLog`, `EnableTouchpixxLogContinuousMode`, `GetTouchpixxStatus`
