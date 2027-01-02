# PsychPortAudio — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio — 고음질·고정밀 사운드 드라이버](../../docs/PsychSound/PsychPortAudio.md)

---

##### Psychtoolbox > PsychPortAudio

`PsychPortAudio` — PortAudio 사운드 라이브러리를 기반으로 구축된 사운드 드라이버입니다.

### 일반 정보 (General information)

- `version = PsychPortAudio('`[Version](PsychPortAudio-Version.md)`');`
- `oldlevel = PsychPortAudio('`[Verbosity](PsychPortAudio-Verbosity.md)`' [,level]);`
- `count = PsychPortAudio('`[GetOpenDeviceCount](PsychPortAudio-GetOpenDeviceCount.md)`');`
- `devices = PsychPortAudio('`[GetDevices](PsychPortAudio-GetDevices.md)`' [,devicetype] [, deviceIndex]);`

### 일반 설정 (General settings)

- `[oldyieldInterval, oldMutexEnable, lockToCore1, audioserver_autosuspend, workarounds] = PsychPortAudio('`[EngineTunables](PsychPortAudio-EngineTunables.md)`' [, yieldInterval][, MutexEnable][, lockToCore1][, audioserver_autosuspend][, workarounds]);`
- `oldRunMode = PsychPortAudio('`[RunMode](PsychPortAudio-RunMode.md)`', pahandle [,runMode]);`

### 장치 설정 및 종료 (Device setup and shutdown)

- `pahandle = PsychPortAudio('`[Open](PsychPortAudio-Open.md)`' [, deviceid][, mode][, reqlatencyclass][, freq][, channels][, buffersize][, suggestedLatency][, selectchannels][, specialFlags=0]);`
- `pahandle = PsychPortAudio('`[OpenSlave](PsychPortAudio-OpenSlave.md)`', pamaster [, mode][, channels][, selectchannels]);`
- `PsychPortAudio('`[Close](PsychPortAudio-Close.md)`' [, pahandle]);`
- `oldOpMode = PsychPortAudio('`[SetOpMode](PsychPortAudio-SetOpMode.md)`', pahandle [, opModeOverride]);`
- `oldbias = PsychPortAudio('`[LatencyBias](PsychPortAudio-LatencyBias.md)`', pahandle [,biasSecs]);`
- `[oldMasterVolume, oldChannelVolumes] = PsychPortAudio('`[Volume](PsychPortAudio-Volume.md)`', pahandle [, masterVolume][, channelVolumes]);`
- `[underflow, nextSampleStartIndex, nextSampleETASecs] = PsychPortAudio('`[FillBuffer](PsychPortAudio-FillBuffer.md)`', pahandle, bufferdata [, streamingrefill=0][, startIndex=Append]);`
- `bufferhandle = PsychPortAudio('`[CreateBuffer](PsychPortAudio-CreateBuffer.md)`' [, pahandle], bufferdata);`
- `PsychPortAudio('`[DeleteBuffer](PsychPortAudio-DeleteBuffer.md)`'[, bufferhandle] [, waitmode]);`
- `PsychPortAudio('`[RefillBuffer](PsychPortAudio-RefillBuffer.md)`', pahandle [, bufferhandle=0], bufferdata [, startIndex=0]);`
- `PsychPortAudio('`[SetLoop](PsychPortAudio-SetLoop.md)`', pahandle[, startSample=0][, endSample=max][, UnitIsSeconds=0]);`
- `startTime = PsychPortAudio('`[Start](PsychPortAudio-Start.md)`', pahandle [, repetitions=1] [, when=0] [, waitForStart=0] [, stopTime=inf] [, resume=0]);`
- `startTime = PsychPortAudio('`[RescheduleStart](PsychPortAudio-RescheduleStart.md)`', pahandle, when [, waitForStart=0] [, repetitions] [, stopTime]);`
- `status = PsychPortAudio('`[GetStatus](PsychPortAudio-GetStatus.md)`' pahandle);`
- `[audiodata absrecposition overflow cstarttime] = PsychPortAudio('`[GetAudioData](PsychPortAudio-GetAudioData.md)`', pahandle [, amountToAllocateSecs][, minimumAmountToReturnSecs][, maximumAmountToReturnSecs][, singleType=0]);`
- `[startTime endPositionSecs xruns estStopTime] = PsychPortAudio('`[Stop](PsychPortAudio-Stop.md)`', pahandle [,waitForEndOfPlayback=0] [, blockUntilStopped=1] [, repetitions] [, stopTime]);`
- `PsychPortAudio('`[UseSchedule](PsychPortAudio-UseSchedule.md)`', pahandle, enableSchedule [, maxSize = 128]);`
- `[success, freeslots] = PsychPortAudio('`[AddToSchedule](PsychPortAudio-AddToSchedule.md)`', pahandle [, bufferHandle=0][, repetitions=1][, startSample=0][, endSample=max][, UnitIsSeconds=0][, specialFlags=0]);`

---

`PsychPortAudio` — Psychtoolbox-3용 고정밀 사운드 드라이버입니다.

`PsychPortAudio`는 PTB-3를 위한 전용 사운드 드라이버입니다. 다른 모든 사운드 드라이버와 PTB의 구형 `SND()` 함수를 대체합니다.

### PsychPortAudio가 제공하는 기능 (PsychPortAudio provides the following features)

- (정상적으로 동작하는 하드웨어에서) 다른 사운드 드라이버에 비해 매우 낮은 시작 지연 시간(onset latency)으로 사운드 재생을 즉시 시작할 수 있습니다.
- 예약된 미래의 시스템 시각에 재생을 시작할 수 있습니다. 예를 들어 미래의 특정 시각(예: 시각 자극 제시 시각)에 사운드 시작을 예약한 뒤 MATLAB 코드에서 다른 작업을 수행할 수 있습니다. 예약된 재생 시작은 일부 시스템 구성에서 서브밀리초(sub-millisecond) 수준까지 정확할 수 있습니다.
- 사운드 시작을 기다리거나, 즉시 코드 실행을 이어갈 수 있습니다.
- 비동기 동작(Asynchronous operation): 코드가 다른 작업을 계속 수행하는 동안 사운드 재생이 백그라운드에서 동작합니다.
- 무한 반복 재생, 또는 사운드를 `'n'`회 반복 재생할 수 있습니다.
- 복잡한 오디오 스케줄(schedule)을 정의할 수 있습니다. 어떤 사운드가 언제 시작하고, 멈추고, 전환되는지를 높은 타이밍 정밀도로 제어하는 "재생 목록(playlists)"을 구성합니다.
- 고급 오디오 믹싱(mixing) 기능을 제공합니다.
- 모든 주요 이벤트에 대한 타임스탬프와 상태 정보를 반환합니다.
- 다채널 장치(예: 8채널 사운드카드)를 지원합니다.
- 일부 시스템에서 다채널 사운드 캡처(capture) 및 전이중(full-duplex) 사운드 캡처·재생을 지원합니다.
- 여러 사운드카드를 열거하고 열고 병렬로 사용할 수 있습니다.
- (MATLAB 자체 사운드 기능에 비해) 신뢰성이 높습니다.
- 효율적이며 CPU 부하를 매우 낮게 유지합니다.

저지연 구성에 대한 자세한 내용은 `"help InitializePsychSound"`를 참고하십시오. (저지연에 특별한 중점을 두지 않은) 매우 기본적인 사운드 출력 데모는 `"help BasicSoundOutputDemo"`를 참고하십시오. 사운드 캡처의 기본 데모는 `"BasicSoundInputDemo"`를 참고하십시오. `"DelayedSoundFeedbackDemo"`는 지연 시간을 제어할 수 있는 간단한 오디오 피드백 루프를 구현하는 방법을 보여 줍니다. 스케줄링(scheduling), 변조(modulation), 믹싱(mixing)을 보여 주는 데모도 있습니다(`BasicSoundScheduleDemo`, `BasicAMAndMixScheduleDemo`, `TurnTableDemo`, `BasicSoundPhaseShiftDemo` 참고). `SimpleVoiceTriggerDemo`는 음성 반응 시간(vocal reaction times)을 기록하는 방법을 보여 줍니다. `KeyboardLatencyTest`는 오디오를 사용하여 키보드, 마우스, 터치패드, 터치스크린, 각종 응답 버튼 박스 등 다양한 사람 입력 장치의 응답 타이밍 동작과 타이밍 정확도를 측정합니다.

`PsychPortAudioTimingTest`와 `PsychPortAudioDataPixxTimingTest`는 PA의 사운드 시작 지연 시간과 정확도를 테스트하기 위해 사용하는 스크립트입니다. 이 스크립트들은 완벽하게 동기화된 시청각(audio-visual) 자극 시작을 구현하는 예제로도 활용할 수 있습니다.

지원되는 하위 함수의 개요를 보려면 `"PsychPortAudio"`를 입력하고, 특정 하위 함수의 도움말을 보려면 `"PsychPortAudio Subfunctionname?"`을 입력하십시오.

**주의 (CAUTION):** `PsychPortAudio()`를 처음 호출하기 전에 **반드시** `InitializePsychSound`를 호출해야 합니다! 이 호출을 생략하면 `"Invalid MEX file"` 오류와 함께 드라이버 초기화가 실패할 수 있습니다!

`PsychPortAudio`는 이식성 있는 실시간 사운드를 위한 무료 오픈소스 사운드 라이브러리인 PortAudio의 수정 버전을 기반으로 구축되었습니다: http://www.portaudio.com
