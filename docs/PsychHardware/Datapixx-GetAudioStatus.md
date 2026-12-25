# Datapixx('GetAudioStatus') — 오디오 상태 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetAudioStatus
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`status = Datapixx('GetAudioStatus');`

다음 오디오 상태 정보를 담은 구조체를 반환해요.

- `scheduleRunning`은 오디오 파형 재생 스케줄이 지금 실행 중이면 1, 멈춰 있으면 0이에요.
- `scheduleOnset`은 `StartAudioSchedule` 실행부터 첫 오디오 업데이트까지 프로그래밍된 지연(초)이에요.
- `scheduleRate`는 초당 샘플 수로 나타낸 오디오 샘플레이트예요.
- `lrMode`는 왼쪽/오른쪽 귀 업데이트 모드예요(자세한 내용은 `SetAudioSchedule`을 보세요).
- `volumeAudioOutLeft`는 Audio Out 잭으로 라우팅된 왼쪽 채널 볼륨이에요.
- `volumeAudioOutRight`는 Audio Out 잭으로 라우팅된 오른쪽 채널 볼륨이에요.
- `volumeSpeakerLeft`는 내부 스피커로 라우팅된 왼쪽 채널 볼륨이에요.
- `volumeSpeakerRight`는 내부 스피커로 라우팅된 오른쪽 채널 볼륨이에요.
- `bufferBaseAddress`는 Datapixx 안 파형 데이터 버퍼의 베이스 주소예요.
- `bufferSize`는 파형 데이터 버퍼의 바이트 수예요.
- `numBufferFrames`는 `SetAudioSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 전체 오디오 샘플 수예요.
- `currentWriteFrame`은 다음 스트리밍 `WriteAudioBuffer` 호출이 쓸 버퍼 프레임이에요.
- `currentReadFrame`은 오디오 송신기가 지금 읽고 있는 버퍼 프레임이에요.
- `freeBufferFrames` = numBufferFrames - (currentWriteFrame - currentReadFrame)이에요. 스트리밍 오버플로를 일으키지 않고 다음 스트리밍 모드 `WriteAudioBuffer` 호출로 쓸 수 있는 최대 프레임 수예요.
- `maxScheduleFrames`는 0이 아니면 스케줄을 자동으로 멈추는 `currentReadFrame` 값이에요.
- `numStreamUnderflows`는 `SetAudioSchedule` 이후 일어난 `WriteAudioBuffer` 스트리밍 언더플로 수예요. 자세한 내용은 `WriteAudioBuffer`를 보세요.
- `numStreamOverflows`는 `SetAudioSchedule` 이후 일어난 `WriteAudioBuffer` 스트리밍 오버플로 수예요. 자세한 내용은 `WriteAudioBuffer`를 보세요.

예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetAudioSchedule`, `StartAudioSchedule`, `StopAudioSchedule`, `WriteAudioBuffer`
