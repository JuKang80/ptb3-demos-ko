# Datapixx('GetAdcStatus') — ADC 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetAdcStatus')` — 아래 ADC 상태 정보를 담은 구조체를 돌려줘요.

- `dacAdcLoopback`: ADC 입력이 내부에서 DAC 출력으로 구동되면 1, ADC 입력이 실제 아날로그 입력을 보고하면 0이에요.
- `freeRunning`: ADC 하드웨어가 계속 샘플링하면 1, ADC 수집 스케줄 틱에서만 샘플링하면 0이에요.
- `scheduleRunning`: 아날로그 수집 스케줄이 지금 실행 중이면 1, 멈췄으면 0이에요.
- `scheduleOnset`: `StartAdcSchedule` 실행부터 첫 ADC 샘플 수집까지 프로그램된 지연 시간(초)이에요.
- `scheduleRate`: 이어지는 ADC 샘플을 수집하는 속도예요.
- `scheduleRateUnits`: 프로그램된 `scheduleRate` 단위예요. 1은 샘플/초, 2는 샘플/비디오 프레임, 3은 초/샘플이에요.
- `numChannels`: 수집하도록 스케줄된 ADC 채널 수예요.
- `chanSelString`: ADC 채널마다 선택 상태 문자 하나씩을 담은 문자열이에요. 채널이 스케줄되지 않았으면 문자는 `-`이고, 아니면 채널 번호예요(예: `01234567--------`는 채널 0~7은 수집 버퍼에 저장되지만 채널 8~15는 저장되지 않는다는 뜻이에요).
- `chanRefString`: ADC 채널마다 기준 상태 문자 하나씩을 담은 문자열이에요. `-`는 접지 기준 싱글엔드, `D`는 옆 채널 기준 완전 차동, `0`은 REF0 기준 차동, `1`은 REF1 기준 차동이에요.
- `bufferBaseAddress`: Datapixx 안 수집 데이터 버퍼의 기준 주소예요.
- `bufferSize`: 수집 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`: 수집 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`: 다음에 수집할 ADC 샘플이 쓸 버퍼 프레임이에요.
- `currentReadFrame`: 다음 스트리밍 `ReadAdcBuffer` 호출이 읽을 버퍼 프레임이에요.
- `newBufferFrames`: `currentWriteFrame - currentReadFrame`이에요. 스트리밍 언더플로를 일으키지 않고 다음 `ReadAdcBuffer` 스트리밍 호출로 읽을 수 있는 최대 프레임 수예요.
- `maxScheduleFrames`: 0이 아니면, 스케줄을 자동으로 멈추게 할 `currentWriteFrame` 값이에요.
- `numStreamUnderflows`: `SetAdcSchedule` 이후 일어난 `ReadAdcBuffer` 스트리밍 언더플로 횟수예요. 자세한 내용은 `ReadAdcBuffer`를 보세요.
- `numStreamOverflows`: `SetAdcSchedule` 이후 일어난 `ReadAdcBuffer` 스트리밍 오버플로 횟수예요. 자세한 내용은 `ReadAdcBuffer`를 보세요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `SetAdcSchedule`, `StartAdcSchedule`, `StopAdcSchedule`, `ReadAdcBuffer`
