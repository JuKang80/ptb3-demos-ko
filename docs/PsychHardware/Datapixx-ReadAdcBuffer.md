# Datapixx('ReadAdcBuffer') — ADC 버퍼 데이터 올려받기

- 원문: https://psychtoolbox.org/docs/Datapixx-ReadAdcBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[bufferData, bufferTimetags, underflow, overflow] = Datapixx('ReadAdcBuffer', numFrames [, bufferAddress])` — Datapixx 내부 수집 버퍼의 ADC 데이터를 로컬 호스트로 올려받아요.

- `numFrames`: 올려받을 수집 프레임 수예요. 스트리밍 응용에서는 `GetAdcStatus`가 돌려주는 `newBufferFrames`를 넘기지 않아야 해요. 기존 `bufferData` 출력 인자의 크기에 `numFrames`를 맞추면 동적 메모리 할당 부담을 줄일 수 있어요.
- `bufferAddress`: 버퍼 데이터가 있는 Datapixx RAM의 바이트 주소예요. 이 인자를 주지 않으면 마지막 `SetAdcSchedule` 호출에 넘긴 `bufferBaseAddress` 값을 써요. `bufferAddress`에 -1을 지정하면 마지막 `SetAdcSchedule` 호출에서 정의한 버퍼에서 데이터를 스트리밍해요.
- `bufferData`: 수집한 ADC 전압의 2차원 행렬이에요. 행마다 ADC 채널 하나의 수집 데이터가 들어가고, 열마다 각 ADC 채널의 수집 데이터 하나씩이 들어가요. `ReadAdcBuffer`는 돌려줄 채널 수가 마지막 `SetAdcSchedule` 호출에 넘긴 채널 수와 같다고 가정해요.
- `bufferTimetags`: 수집 타임태그의 행 벡터예요. `bufferData`의 수집 프레임마다 타임태그가 하나씩 있고, Datapixx 전원이 켜진 뒤 지난 시간을 배정밀도 초 단위로 나타내요.
- `underflow`와 `overflow`: 스트리밍 `ReadAdcBuffer` 호출이 데이터를 너무 빨리 읽으면 언더플로, 너무 느리게 읽으면 오버플로가 1로 설정돼요. `bufferAddress`에 -1을 넘기면 `ReadAdcBuffer`는 순환 버퍼에서 연속 수집 데이터를 스트리밍해요.

스트리밍 수집에서는 올려받은 데이터 프레임이 항상 수집 프레임보다 뒤에 머물게 하면서, 수집한 데이터가 수집 버퍼를 넘치지 않게 해야 해요. `GetAdcStatus`가 돌려주는 `newBufferFrames` 필드는 `ReadAdcBuffer`로 읽을 수 있는 최대 프레임 수를 나타내요. 이보다 많이 읽으면 언더플로가 일어나 수집 데이터에 오류가 생겨요. 스트리밍 데이터를 충분히 빨리 읽지 않아 `newBufferFrames`가 버퍼 크기(`SetAdcSchedule`에 넘긴 `numBufferFrames`)를 넘으면 오버플로가 일어나 데이터를 잃어요. 언더플로·오버플로 플래그를 돌려주는 것에 더해, `GetAdcStatus`가 돌려주는 `numStreamUnderflows`·`numStreamOverflows` 필드도 늘어 나요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `SetAdcSchedule`, `StartAdcSchedule`, `StopAdcSchedule`, `GetAdcStatus`

[역주] 원문의 `SetAdcSchedule)` 표기는 닫는 괄호가 링크 안에 들어간 것으로 보여요.
