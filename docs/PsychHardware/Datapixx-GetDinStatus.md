# Datapixx('GetDinStatus') — 디지털 입력 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDinStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetDinStatus');`

다음 디지털 입력 상태 정보를 담은 구조체를 반환해요.

- `doutDinLoopback`은 디지털 입력이 디지털 출력으로 내부 구동되면 1, db-25 커넥터의 실제 입력을 보고하면 0이에요.
- `dataDirection`은 24비트 중 어느 비트가 출력을 구동하는지 보여 주는 마스크예요.
- `dataOutStrength`는 `SetDinDataDirection`으로 출력이 활성화된 포트의 구동 강도예요.
- `debounce`는 디지털 입력이 30밀리초 동안 디바운스되면 1이에요.
- `logRunning`은 전이 로깅이 현재 활성화돼 있으면 1, 중지됐으면 0이에요.
- `bufferBaseAddress`는 Datapixx 안 수집 데이터 버퍼의 기준 주소예요.
- `bufferSize`는 수집 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`는 수집 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`은 다음 수집 샘플이 기록될 버퍼 프레임이에요.
- `currentReadFrame`은 다음 `ReadDinLog` 호출로 읽을 버퍼 프레임이에요.
- `newLogFrames` = currentWriteFrame - currentReadFrame이에요. 언더플로를 일으키지 않고 다음 `ReadDinLog` 호출로 읽을 수 있는 최대 프레임 수예요.
- `numLogUnderflows`는 `SetDinLog` 이후 발생한 `ReadDinLog` 언더플로 수예요. 자세한 내용은 `ReadDinLog`를 보세요.

예제는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `SetDinLog`, `StartDinLog`, `StopDinLog`, `ReadDinLog`
