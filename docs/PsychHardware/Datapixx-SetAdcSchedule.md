# Datapixx('SetAdcSchedule') — ADC 수집 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetAdcSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetAdcSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, channelList=0] [, bufferBaseAddress=4e6] [, numBufferFrames=maxScheduleFrames])` — ADC가 스스로 아날로그 신호를 수집하는 스케줄을 설정해요.

- `scheduleOnset`: 스케줄 시작부터 첫 ADC 샘플 수집까지의 지연 시간이에요. 배정밀도(double precision) 초 단위로 줘요.
- `scheduleRate`: 이어지는 샘플을 수집하는 속도예요. 숫자 하나면 정수 샘플/초로 해석해요. 원소 2개 배열이면 첫 원소가 속도, 둘째 원소가 단위예요. 단위 1은 정수 샘플/초, 2는 정수 샘플/비디오 프레임, 3은 배정밀도 초/샘플(샘플 주기)이에요. 어떤 형식을 써도 결과 샘플링 속도는 200kHz를 넘을 수 없어요.
- `maxScheduleFrames`: 수집 데이터 길이를 아는지에 따라 두 방식이 있어요. 길이를 알면(예: 샘플 100000개) 그 값을 넘기면 되고, `StartAdcSchedule`로 시작한 스케줄은 그만큼 수집하면 자동으로 끝나요. 길이를 모르면 0을 넘기고, 수집은 `StopAdcSchedule`로 직접 멈출 때까지 이어져요.
- `channelList`: 수집 버퍼에 저장할 ADC 채널과, 각 전압에 쓸 차동 전압 기준을 담은 2차원 행렬이에요. 첫 행은 0부터 `GetAdcNumChannels`-1 범위의 정수 1개 이상으로, 수집할 채널 목록이에요. 둘째 행은 채널별 차동 전압 기준을 0~3 코드로 표시해요. 코드 0은 차동 뺄셈 없이 모든 아날로그 입력을 접지 기준으로 재는 싱글엔드(single-ended) 수집이에요. 코드 1은 완전 차동 입력으로, 옆 채널 전압을 뺀 뒤 수집해요(예: ADC0을 코드 1로 수집하면 ADC0 전압에서 ADC1 전압을 뺀 값을 버퍼에 써요). 이 방식은 보통 짝수 채널만 수집해서 쓸 수 있는 채널 수가 절반으로 줄어요. 코드 2는 REF0 아날로그 입력을 기준으로 한 차동 입력이에요(핀 배치는 Datapixx 사용자 설명서 참조). 고임피던스 차동 입력의 이점을 얻으면서 완전 차동처럼 채널 절반을 버리지 않아도 돼요. 코드 3은 REF1 아날로그 입력을 기준으로 한 차동 입력이에요. 한 수집 스케줄 안에서 채널마다 다른 코드를 쓸 수 있어요. 예를 들어 ADC0과 ADC1은 싱글엔드로, ADC2는 ADC3 기준으로, ADC4/5/6/7은 REF0 기준으로 수집할 수 있어요. `channelList`에 채널 행 하나만 넘겨도 되는데, 그러면 모든 ADC 채널을 싱글엔드로 수집해요.
- `bufferBaseAddress`: 수집한 데이터를 담을 Datapixx 안 RAM 버퍼의 시작 주소예요. `StartAdcSchedule`를 호출한 뒤 `ReadAdcBuffer`로 이 주소에서 수집 데이터를 올려받아요.
- `numBufferFrames`: Datapixx RAM 안 수집 버퍼의 원하는 크기예요. 많은 응용에서는 스트리밍 없이 전체 데이터셋을 수집할 만큼 RAM이 충분해서, 기본값인 `maxScheduleFrames`로 둬도 돼요. Datapixx에는 보통 내부 RAM이 128MB 있고, 모든 입출력 하위 시스템(DAC/ADC/AUDIO 등)이 나눠 써요. 시스템의 RAM 양은 `Datapixx('GetRamSize')`로 조회할 수 있어요. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 0이면, 수집 프레임 카운터가 `numBufferFrames`의 배수에 닿을 때마다 수집 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아가요. 이 순환 버퍼 효과로 길이 제한 없이 아날로그 데이터셋을 수집할 수 있어요. `GetAdcStatus`가 돌려주는 `newBufferFrames`를 지켜보면서, `ReadAdcBuffer`를 스트리밍 모드로 써서 새로 수집된 데이터를 Datapixx RAM에서 호스트로 올려받으면 돼요.

`StartAdcSchedule`를 호출할 때마다 그 앞에 `SetAdcSchedule` 호출이 있어야 해요. 즉 `StartAdcSchedule`를 여러 번 호출하면 각각 자기 `SetAdcSchedule` 호출이 필요해요. 스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현돼요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `StartAdcSchedule`, `StopAdcSchedule`, `GetAdcStatus`, `ReadAdcBuffer`

[역주] 원문의 "preceeded"는 "preceded"의 오타로 보여요. 또 `SetAdcSchedule)`처럼 닫는 괄호가 링크 안에 들어간 표기가 있어요.
