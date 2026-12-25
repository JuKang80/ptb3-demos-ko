# Datapixx('GetDoutStatus') — 디지털 출력 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDoutStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetDoutStatus');`

다음 디지털 출력 상태 정보를 담은 구조체를 반환해요.

- `buttonSchedules`: DIN 버튼 누름이 자동 DOUT 스케줄을 일으키면 1이에요.
- `backlightPulse`: LCD 백라이트 LED 켜짐이 DOUT15로 게이팅되면 1이에요.
- `scheduleRunning`: 디지털 출력 파형 재생 스케줄이 실행 중이면 1, 멈춰 있으면 0이에요.
- `scheduleOnset`: `StartDoutSchedule` 실행과 첫 TTL 출력 업데이트 사이의 프로그래밍된 지연(초)이에요.
- `scheduleRate`: 생성된 파형이 샘플링되는 속도예요.
- `scheduleRateUnits`: `scheduleRate`의 프로그래밍된 단위예요. 1은 초당 샘플 수, 2는 비디오 프레임당 샘플 수, 3은 샘플당 초예요.
- `bufferBaseAddress`: Datapixx 안 파형 데이터 버퍼의 베이스 주소예요.
- `bufferSize`: 파형 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`: `SetDoutSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`: 다음 스트리밍 `WriteDoutBuffer` 호출이 쓸 버퍼 프레임이에요.
- `currentReadFrame`: 지금 디지털 출력으로 보내고 있는 버퍼 프레임이에요.
- `freeBufferFrames`: `numBufferFrames - (currentWriteFrame - currentReadFrame)`예요. 스트리밍 오버플로를 일으키지 않고 다음 `WriteDoutBuffer` 호출로 쓸 수 있는 최대 프레임 수예요.
- `maxScheduleFrames`: 0이 아니면 스케줄을 자동으로 멈추는 `currentReadFrame` 값이에요.
- `numStreamUnderflows`: `SetDoutSchedule` 이후 발생한 `WriteDoutBuffer` 스트리밍 언더플로 수예요. 자세한 내용은 `WriteDoutBuffer`를 보세요.
- `numStreamOverflows`: `SetDoutSchedule` 이후 발생한 `WriteDoutBuffer` 스트리밍 오버플로 수예요. 자세한 내용은 `WriteDoutBuffer`를 보세요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `SetDoutSchedule`, `StartDoutSchedule`, `StopDoutSchedule`, `WriteDoutBuffer`
