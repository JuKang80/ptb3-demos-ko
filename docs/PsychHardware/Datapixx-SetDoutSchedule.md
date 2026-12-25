# Datapixx('SetDoutSchedule') — 디지털 출력 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDoutSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDoutSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, bufferBaseAddress=8e6] [, numBufferFrames=maxScheduleFrames]);`

자율 TTL 디지털 출력 파형 재생 스케줄을 설정해요. 디지털 출력 스케줄은 "Digital OUT" db-25 커넥터의 DOUT0-DOUT15 비트를 구동해요. 디지털 출력 파형으로 복잡한 트리거 시퀀스와 임의의 디지털 파형을 만들 수 있어요.

- `scheduleOnset`: 스케줄 시작과 첫 파형 샘플이 디지털 출력으로 보내지는 시점 사이의 원하는 지연이에요. 배정밀도 초 단위예요.
- `scheduleRate`: 연속 파형 샘플이 디지털 출력으로 보내지는 속도예요. 형식이 두 가지예요. 숫자 하나면 정수 샘플/초를 지정해요. 원소 2개 배열이면 첫 원소가 속도를, 둘째 원소가 속도 단위를 지정해요. 단위가 1이면 정수 샘플/초, 2이면 정수 샘플/비디오 프레임, 3이면 배정밀도 초/샘플(샘플 주기)로 해석해요. 어떤 형식을 골라도 결과 갱신 속도는 10 MHz를 넘을 수 없어요.
- `maxScheduleFrames`: 전체 파형 길이가 고정돼 알려졌는지에 따라 모드가 두 가지예요. 파형 길이를 알면(예: 샘플 100000개) 그 값을 넘겨요. 이 모드에서는 `StartDoutSchedule`로 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 끝나요. 파형 길이를 미리 모르면 0을 넘겨요. 이 모드에서는 `StopDoutSchedule`로 수동 종료할 때까지 파형이 계속돼요.
- `bufferBaseAddress`: Datapixx 안에서 파형 데이터를 담는 RAM 버퍼의 시작 주소예요. `StartDoutSchedule`을 호출하기 전에 `WriteDoutBuffer`로 이 주소에 파형 데이터를 내려받으세요.
- `numBufferFrames`: Datapixx RAM 안 파형 버퍼의 크기예요. 많은 응용에서는 재생을 시작하기 전에 `WriteDoutBuffer`로 완성된 파형 여러 개를 내려받을 만큼 RAM이 충분해요. 그런 경우 `numBufferFrames`는 기본값인 `maxScheduleFrames`로 둬도 돼요. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 0이면, 파형 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 파형 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아가요. 이 원형 버퍼 효과로 임의로 긴 파형을 디지털 출력 스케줄로 스트리밍할 수 있어요. `GetDoutStatus`가 돌려주는 `freeBufferFrames`를 지켜보면서 스트리밍 모드의 `WriteDoutBuffer`로 이미 재생된 버퍼 공간에 새 파형 데이터를 덧붙이면 돼요. 원형 버퍼 효과는 주기 파형을 효율적으로 구현하는 데도 쓸 수 있어요. 높음 하나와 낮음 하나, 샘플 2개만 채운 버퍼로 주기 클록 출력을 만들면 클록 출력이 계속 돌아요.

`StartDoutSchedule` 호출마다 그 앞에 `SetDoutSchedule` 호출이 있어야 해요(즉 `StartDoutSchedule`을 여러 번 호출하면 각각 자기 `SetDoutSchedule` 호출이 필요해요).
[역주] 원문은 이 문장에서 preceeded로 적고, 닫는 괄호 위치도 어긋나 있어요. preceded의 오타예요.

스케줄 타이밍은 마이크로초 정밀도로 하드웨어에서 구현돼요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `WriteDoutBuffer`, `StartDoutSchedule`, `StopDoutSchedule`, `GetDoutStatus`
