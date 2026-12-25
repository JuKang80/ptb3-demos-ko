# Datapixx('SetMicrophoneSchedule') — 오디오 입력 획득 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetMicrophoneSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);`

오디오 입력 획득 스케줄을 설정해요.

- `scheduleOnset`은 스케줄 시작부터 첫 오디오 샘플 획득까지 원하는 지연(배정밀도 초)이에요.
- `scheduleRate`는 연속 오디오 샘플을 획득하는 속도예요. 초당 샘플 수로 주며 8000~96000 범위여야 해요. 오디오 입력과 출력 시스템은 타이밍 자원을 공유해서, 동시에 실행할 때는 같은 속도로 설정해야 해요. 구체적으로 `SetMicrophoneSchedule`은 오디오 출력 속도를 여기서 넘긴 값과 같아지도록 덮어쓰는 부작용이 있어요.
- `maxScheduleFrames`는 획득 데이터셋 길이가 고정돼 알려져 있는지에 따라 두 모드로 동작해요. 길이를 알면(예: 100000샘플) 그 값을 그대로 넘기면 돼요. 이 모드에서는 `StartMicrophoneSchedule`로 스케줄을 시작한 뒤 `maxScheduleFrames`만큼 획득하면 스케줄이 자동으로 끝나요. 길이를 미리 모르면 0을 넘겨요. 이 모드에서는 `StopMicrophoneSchedule`로 수동으로 멈출 때까지 획득이 계속돼요.
- `lrMode`는 마이크 왼쪽/오른쪽 채널을 획득 스케줄 버퍼에 어떻게 저장할지 지정해요.
  - 0: MONO, 왼쪽/오른쪽 데이터 평균을 버퍼에 써요.
  - 1: LEFT, 왼쪽 데이터만 버퍼에 써요.
  - 2: RIGHT, 오른쪽 데이터만 버퍼에 써요.
  - 3: STEREO, 왼쪽과 오른쪽 데이터를 모두 버퍼에 써요.
  - STEREO를 고르면 `ReadMicrophoneBuffer`에서 데이터 2행이 반환돼요.
- `bufferBaseAddress`는 Datapixx 안에서 획득 데이터를 담을 RAM 버퍼의 시작 주소를 지정해요. `StartMicrophoneSchedule`을 호출한 뒤 이 주소에서 `ReadMicrophoneBuffer`로 획득 데이터를 업로드하면 돼요.
- `numBufferFrames`는 Datapixx RAM 안 획득 버퍼의 원하는 크기예요. 많은 응용에서는 스트리밍 없이 전체 데이터셋을 획득할 만큼 Datapixx RAM이 충분해요. 그런 경우 `numBufferFrames`는 기본값인 `maxScheduleFrames`로 두면 돼요. Datapixx에는 보통 모든 I/O 서브시스템(DAC/ADC/AUDIO 등)이 공유하는 128MB 내부 RAM이 있어요. 시스템 RAM 양은 `Datapixx('GetRamSize')`로 조회할 수 있어요. `maxScheduleFrames`가 `numBufferFrames`보다 크면(또는 0이면) 획득 프레임 카운터가 `numBufferFrames`의 배수에 닿을 때마다 획득 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아가요. 이 순환 버퍼 효과를 이용하면 임의로 긴 오디오 데이터셋을 획득할 수 있어요. `GetMicrophoneStatus`가 반환하는 `newBufferFrames`를 모니터링하면서 스트리밍 모드 `ReadMicrophoneBuffer`로 새로 획득한 데이터를 Datapixx RAM에서 호스트로 업로드하면 돼요.
- `StartMicrophoneSchedule`을 호출할 때마다 그 전에 `SetMicrophoneSchedule`을 호출해야 해요(즉 `StartMicrophoneSchedule`을 여러 번 호출하면 각각 자기 `SetMicrophoneSchedule` 호출이 필요해요).
  - [역주] 원문은 "preceeded"로 적혀 있어요. preceded의 오타로 보여요. 또 괄호가 하나 더 닫혀 있어요.

예제는 `DatapixxMicrophone*Demo`와 `DatapixxAudioFeedbackDemo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetMicrophoneSource`, `GetMicrophoneGroupDelay`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`, `ReadMicrophoneBuffer`
