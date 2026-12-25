# Datapixx('GetTouchpixxStatus') — TOUCHPixx 터치 패널 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetTouchpixxStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetTouchpixxStatus');`

다음 TOUCHPixx 터치 패널 상태 정보를 담은 구조체를 반환해요.

- `enabled`는 TOUCHPixx 터치 패널 하드웨어가 있고 켜져 있으면 1이에요.
- `touchPanelMode`는 저항식 터치 패널이면 0, 정전식 터치 패널이면 1이에요.
- `stabilizeDuration`은 `GetTouchpixxCoords()`에서 터치로 인식되기 전에 TOUCHPixx 패널 좌표가 안정돼 있어야 하는 시간을 초 단위로 나타내요.

[역주] 원문은 `GetTouchpixxCoords()`라고 적었는데, 실제 하위 명령 이름은 `GetTouchpixxCoordinates`예요.

- `isPressed`는 터치 패널이 지금 눌려 있으면 1이에요.
- `touchX`, `touchY`는 현재 터치 좌표예요. 자세한 내용은 `GetTouchpixxCoordinates`를 보세요.
- `logRunning`은 TOUCHPixx 활동이 RAM 버퍼에 기록되고 있으면 1이에요.
- `logContinuous`는 패널 터치 동안 연속 위치/타임태그 업데이트가 200Hz로 기록되면 1이고, 로깅이 처음 눌림과 해제 이벤트만 반환하면 0이에요.
- `bufferBaseAddress`는 Datapixx 안 획득 데이터 버퍼의 베이스 주소예요.
- `bufferSize`는 획득 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`는 획득 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`은 다음 획득 샘플이 쓰일 버퍼 프레임이에요.
- `currentReadFrame`은 다음 `ReadTouchpixxLog` 호출이 읽을 버퍼 프레임이에요.
- `newLogFrames` = currentWriteFrame - currentReadFrame이에요. 언더플로를 일으키지 않고 다음 `ReadTouchpixxLog` 호출로 읽을 수 있는 최대 프레임 수예요.
- `numLogUnderflows`는 `SetTouchpixxLog` 이후 일어난 `ReadTouchpixxLog` 언더플로 수예요. 자세한 내용은 `ReadTouchpixxLog`를 보세요.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`
