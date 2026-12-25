# Datapixx('SetAudioSchedule') — 자율 오디오 파형 재생 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetAudioSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetAudioSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=16e6] [, numBufferFrames=maxScheduleFrames]);`

자율 오디오 파형 재생 스케줄을 설정해요.

- `scheduleOnset`은 스케줄 시작부터 첫 오디오 파형 샘플이 재생될 때까지 원하는 지연(배정밀도 초)이에요.
- `scheduleRate`는 연속 파형 샘플이 오디오 송신기로 보내지는 속도예요. 초당 샘플 수로 주어지며 8000-96000 범위여야 해요.
- `maxScheduleFrames`는 전체 파형 길이가 고정돼 알려져 있는지에 따라 두 가지 모드가 있어요. 파형 길이를 알면(예: 샘플 100000개) `maxScheduleFrames`에 100000을 그대로 넘기세요. 이 모드에서는 `StartAudioSchedule`로 오디오 파형 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 종료돼요. 파형 길이를 미리 모르면 `maxScheduleFrames`에 0을 넘기세요. 이 모드에서는 `StopAudioSchedule`로 수동으로 멈출 때까지 파형이 계속돼요.
- `lrMode`는 파형 버퍼에서 왼쪽/오른쪽 귀를 어떻게 업데이트할지 지정해요. 값은 다음과 같아요.
  - 0: MONO, 각 오디오 스케줄 데이터가 왼쪽과 오른쪽 귀 모두로 가요.
  - 1: LEFT, 각 오디오 스케줄 데이터가 왼쪽 귀로만 가요.
  - 2: RIGHT, 각 오디오 스케줄 데이터가 오른쪽 귀로만 가요.
  - 3: STEREO, 오디오 데이터 쌍이 왼쪽/오른쪽 귀로 가요.

  STEREO를 선택하면 `WriteAudioBuffer`로 데이터 2행을 다운로드해야 해요.
- `bufferBaseAddress`는 Datapixx 안에서 파형 데이터를 담는 RAM 버퍼의 시작을 지정해요. `StartAudioSchedule`을 호출하기 전에 `WriteAudioBuffer`로 이 주소에 오디오 파형 데이터를 다운로드하세요.
- `numBufferFrames`는 Datapixx RAM 안 파형 버퍼의 크기를 지정해요. 많은 응용에서는 재생을 시작하기 전에 `WriteAudioBuffer`로 완성된 파형을 여러 개 다운로드할 만큼 Datapixx RAM이 충분해요. 이런 경우 `numBufferFrames`는 기본값인 `maxScheduleFrames`로 둘 수 있어요. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 0이면, 파형 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 파형 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아가요. 이 순환 버퍼 효과로 임의로 긴 파형을 오디오 스케줄로 스트리밍할 수 있어요. `GetAudioStatus`가 반환하는 `freeBufferFrames`를 모니터링하고, 스트리밍 모드의 `WriteAudioBuffer`로 이미 재생된 버퍼 공간에 새 파형 데이터를 덧붙이면 돼요. 순환 버퍼 효과는 주기 파형을 매우 효율적으로 구현하는 데도 쓸 수 있어요. 긴 주기 톤버스트에 파형 한 주기만 담은 작은 버퍼를 할당할 수 있어요. 주기 파형은 연속으로 재생되고, 파형 버퍼에 대한 어떤 `WriteAudioBuff`도 생성된 파형을 즉시 업데이트해요.

[역주] 원문은 `WriteAudioBuffer`를 `WriteAudioBuff`로 줄여 적었어요.

모든 `StartAudioSchedule` 호출 앞에는 `SetAudioSchedule` 호출이 preceeded돼야 해요(즉, 여러 번의 `StartAudioSchedule` 호출은 각각 자기만의 `SetAudioSchedule)` 호출이 필요해요).

[역주] 원문은 `preceded`를 `preceeded`로 적었고, `SetAudioSchedule)`처럼 닫는 괄호 위치도 어긋나 있어요.

스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현돼요.

예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `WriteAudioBuffer`, `GetAudioGroupDelay`, `StartAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
