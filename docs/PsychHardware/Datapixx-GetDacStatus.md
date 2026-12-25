# Datapixx('GetDacStatus') — DAC 파형 재생 스케줄 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDacStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetDacStatus')` — DAC 상태 정보를 담은 구조체를 반환해요.

- `scheduleRunning`: DAC 파형 재생 스케줄이 실행 중이면 1, 멈춰 있으면 0이에요.
- `scheduleOnset`: `StartDacSchedule` 실행과 첫 DAC 갱신 사이에 프로그램된 지연 시간(초)이에요.
- `scheduleRate`: 생성 파형이 샘플링되는 속도예요.
- `scheduleRateUnits`: `scheduleRate`의 단위예요. 1은 초당 샘플 수, 2는 비디오 프레임당 샘플 수, 3은 샘플당 초예요.
- `numChannels`: 스케줄과 버퍼에 들어 있는 DAC 채널 수예요.
- `channelString`: DAC 채널마다 상태 문자 하나씩을 담은 문자열이에요. 스케줄되지 않은 채널은 `-`, 스케줄된 채널은 그 채널 번호예요(예: `0–3`은 채널 0과 3이 스케줄됐다는 뜻이에요).

[역주] 원문 예시의 `0–3`은 채널 1·2가 스케줄되지 않았다면 `0--3`으로 적어야 할 자리로 보여요. 대시 두 개가 하나로 합쳐져 표시된 것인지 원문만으로는 미확인이에요.

- `bufferBaseAddress`: Datapixx 안 파형 데이터 버퍼의 기준 주소예요.
- `bufferSize`: 파형 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`: `SetDacSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`: 다음 스트리밍 `WriteDacBuffer` 호출이 쓸 버퍼 프레임이에요.
- `currentReadFrame`: DAC가 지금 읽고 있는 버퍼 프레임이에요.
- `freeBufferFrames`: `numBufferFrames - (currentWriteFrame - currentReadFrame)`예요. 스트리밍 모드에서 오버플로 없이 다음 `WriteDacBuffer` 호출로 쓸 수 있는 최대 프레임 수예요.
- `maxScheduleFrames`: 0이 아니면, 이 값에 `currentReadFrame`이 닿을 때 스케줄이 자동으로 멈춰요.
- `numStreamUnderflows`: `SetDacSchedule` 이후 발생한 `WriteDacBuffer` 스트리밍 언더플로 횟수예요. 자세한 내용은 `WriteDacBuffer`를 보세요.
- `numStreamOverflows`: `SetDacSchedule` 이후 발생한 `WriteDacBuffer` 스트리밍 오버플로 횟수예요. 자세한 내용은 `WriteDacBuffer`를 보세요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `SetDacSchedule`, `StartDacSchedule`, `StopDacSchedule`, `WriteDacBuffer`
