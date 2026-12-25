# Datapixx('GetMicrophoneStatus') — 오디오 입력 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetMicrophoneStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetMicrophoneStatus');`

아래 오디오 입력 상태 정보를 담은 구조체를 반환해요.

- `source`: 오디오 입력 소스예요. 0은 아직 `SetMicrophoneSource`로 설정하지 않은 상태, 1은 고임피던스 "MIC IN" 잭, 2는 라인 레벨 "Audio IN" 잭이에요.
- `gain`: `SetMicrophoneSource`로 설정한 입력 오디오 증폭이에요.
- `audioLoopback`: 오디오 입력이 내부적으로 오디오 출력에 의해 구동되면 1이고, 오디오 입력이 외부 입력 잭의 소리를 디코딩하면 0이에요.
- `scheduleRunning`: 오디오 획득 스케줄이 현재 실행 중이면 1, 멈춰 있으면 0이에요.
- `scheduleOnset`: `StartMicrophoneSchedule` 실행과 첫 오디오 샘플 획득 사이에 프로그램된 지연 시간(초)이에요.
- `scheduleRate`: 초당 샘플 수로 나타낸 오디오 샘플링 속도예요.
- `lrMode`: 왼쪽/오른쪽 귀 획득 모드예요. 자세한 내용은 `SetMicrophoneSchedule`를 보세요.
- `bufferBaseAddress`: Datapixx 안 획득 데이터 버퍼의 기준 주소예요.
- `bufferSize`: 획득 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`: 획득 데이터 버퍼에 들어가는 전체 샘플 수예요.
- `currentWriteFrame`: 다음에 획득한 오디오 샘플이 쓰일 버퍼 프레임이에요.
- `currentReadFrame`: 다음 스트리밍 `ReadMicrophoneBuffer` 호출이 읽을 버퍼 프레임이에요.
- `newBufferFrames`: `currentWriteFrame - currentReadFrame`이에요. 스트리밍 언더플로를 일으키지 않고 다음 스트리밍 모드 `ReadMicrophoneBuffer` 호출로 읽을 수 있는 최대 프레임 수예요.
- `maxScheduleFrames`: 0이 아니면 스케줄을 자동으로 멈추게 하는 `currentWriteFrame` 값이에요.
- `numStreamUnderflows`: `SetMicrophoneSchedule` 이후 발생한 `ReadMicrophoneBuffer` 스트리밍 언더플로 횟수예요. 자세한 내용은 `ReadMicrophoneBuffer`를 보세요.
- `numStreamOverflows`: `SetMicrophoneSchedule` 이후 발생한 `ReadMicrophoneBuffer` 스트리밍 오버플로 횟수예요. 자세한 내용은 `ReadMicrophoneBuffer`를 보세요.

예제는 `DatapixxMicrophone*Demo`와 `DatapixxAudioFeedbackDemo` 파일을 보세요.

같이 보기: `InitAudio`, `SetMicrophoneSchedule`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `ReadMicrophoneBuffer`
