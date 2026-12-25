# Datapixx('SetDacSchedule') — DAC 파형 재생 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDacSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 인자 설명 전부)

`Datapixx('SetDacSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, channelList=0] [, bufferBaseAddress=0] [, numBufferFrames=maxScheduleFrames])` — 자율 DAC 파형 재생 스케줄을 구성해요.

- `scheduleOnset`은 스케줄 시작과 첫 파형 샘플이 DAC로 보내지는 시점 사이의 원하는 지연(배정밀도 초)이에요.
- `scheduleRate`는 이어지는 파형 샘플이 DAC로 보내지는 속도예요. 형식이 두 가지예요. 숫자 하나이거나 원소 2개 배열일 수 있어요. 숫자 하나이면 정수 samples/second를 뜻해요. 원소 2개 배열이면 첫 원소가 속도를, 두 번째 원소가 속도의 단위를 지정해요. units = 1이면 정수 samples/second, units = 2이면 정수 samples/video frame, units = 3이면 배정밀도 seconds/sample(샘플 주기)로 해석해요. 어떤 형식을 골라도 결과 갱신 속도는 1 MHz를 넘을 수 없어요.
- `maxScheduleFrames`는 전체 파형 길이가 고정돼 있고 알려져 있는지에 따라 모드가 두 가지예요. 파형 길이를 알면(예: 샘플 100000개) `maxScheduleFrames`에 100000을 그대로 넘기세요. 이 모드에서는 `StartDacSchedule`로 DAC 파형 스케줄을 시작하면 `maxScheduleFrames`에 도달했을 때 스케줄이 자동으로 종료돼요. 파형 길이를 미리 모르면 `maxScheduleFrames`에 0을 넘기세요. 이 모드에서는 `StopDacSchedule`로 수동으로 멈출 때까지 파형이 계속돼요.
- `channelList`는 파형 버퍼에서 갱신할 DAC 채널 목록이에요. 0부터 `GetDacNumChannels`-1 범위의 정수가 1개 이상 들어 있어야 해요. 스케줄에 넣은 채널 수는 `WriteDacBuffer`로 내려받은 채널 수와 같아야 해요.
- `bufferBaseAddress`는 Datapixx 안에서 파형 데이터를 담는 RAM 버퍼의 시작을 지정해요. `StartDacSchedule`를 호출하기 전에 `WriteDacBuffer`로 이 주소에 파형 데이터를 내려받으세요.
- `numBufferFrames`는 Datapixx RAM 안 파형 버퍼의 크기를 지정해요. 많은 응용에서는 재생을 시작하기 전에 `WriteDacBuffer`로 완성된 파형 여러 개를 내려받을 만큼 Datapixx RAM이 충분해요. 그런 경우 `numBufferFrames`는 기본값인 `maxScheduleFrames`로 둬도 돼요. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 0이면, 파형 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 파형 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아가요. 이 원형 버퍼 효과로 임의로 긴 파형을 DAC 스케줄에 스트리밍할 수 있어요. `GetDacStatus`가 반환하는 `freeBufferFrames`를 지켜보면서, 이미 재생된 버퍼 공간에 `WriteDacBuffer` 스트리밍 모드로 새 파형 데이터를 덧붙이면 돼요. 원형 버퍼 효과는 주기 파형을 아주 효율적으로 구현하는 데도 쓸 수 있어요. 긴 주기 톤버스트(toneburst)에 파형 한 주기만 담은 작은 버퍼를 할당하면 주기 파형이 계속 재생되고, 파형 버퍼에 쓰는 WriteDacBuff는 생성 파형을 즉시 갱신해요.
[역주] 원문의 WriteDacBuff는 WriteDacBuffer의 오타로 보여요.

`StartDacSchedule` 호출마다 그 앞에 `SetDacSchedule` 호출이 있어야 해요(즉 `StartDacSchedule`를 여러 번 호출하면 각각 자기 `SetDacSchedule` 호출이 필요해요).
[역주] 원문의 preceeded는 preceded의 오타예요.

스케줄 타이밍은 마이크로초 정밀도로 하드웨어에서 구현돼요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `WriteDacBuffer`, `StartDacSchedule`, `StopDacSchedule`, `GetDacStatus`
