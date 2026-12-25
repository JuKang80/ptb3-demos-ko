# Datapixx('WriteDoutBuffer') — 디지털 출력 파형 버퍼 쓰기

- 원문: https://psychtoolbox.org/docs/Datapixx-WriteDoutBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[nextBufferAddress, underflow, overflow] = Datapixx('WriteDoutBuffer', bufferData [, bufferAddress=8e6]);`

로컬 호스트에서 Datapixx 내부 디지털 파형 버퍼로 디지털 출력 데이터를 내려받아요. 디지털 출력 파형으로 복잡한 트리거 시퀀스와 임의의 디지털 파형을 만들 수 있어요.

- `bufferData`: 디지털 출력 값의 1차원 벡터예요. 각 원소가 DOUT 비트 0-15의 새 값을 담아요.
- `bufferAddress`: 버퍼가 시작될 Datapixx RAM의 바이트 주소예요. -1을 지정하면 `SetDoutSchedule`에서 마지막으로 정의되고, `bufferAddress`를 -1로 두지 않은 `WriteDoutBuffer` 호출로 초기화한 버퍼의 끝으로 `bufferData`를 스트리밍해요.
- `nextBufferAddress`: `bufferData`를 내려받은 뒤의 다음 Datapixx 주소예요. 한 파형에서 돌려받은 값을 다음 파형의 `bufferAddress`로 넘기면 연속된 디지털 파형 여러 개를 내려받을 수 있어요. Datapixx는 보통 모든 I/O 하위 시스템(DAC/ADC/AUDIO 등)이 공유하는 내부 RAM 128 MB를 가져요. 시스템의 RAM 양은 `Datapixx('GetRamSize')`로 조회해요.
- `underflow`·`overflow`: 스트리밍 `WriteDoutBuffer` 호출이 데이터를 너무 적게 또는 너무 많이 공급하면 1로 설정돼요. `bufferAddress`가 -1이면 원형 버퍼로 연속 파형 데이터를 스트리밍하는 중이에요. 스트리밍 재생에서는 공급 데이터가 재생 위치보다 항상 앞서 있으면서도 재생 버퍼에 들어갈 수 있는 양을 넘지 않게 해야 해요. `GetDoutStatus`가 돌려주는 `freeBufferFrames` 필드가 `WriteDoutBuffer`로 쓸 수 있는 최대 프레임 수를 나타내요. 이보다 많이 쓰면 오버플로가 일어나 생성 파형에 글리치가 생기고, 스트리밍 데이터가 충분히 빨리 공급되지 않으면 옛 데이터가 재생돼 역시 글리치가 생겨요. 이 오류들은 언더플로/오버플로 플래그 반환과 함께 `GetDoutStatus`가 돌려주는 `numStreamUnderflows`/`numStreamOverflows` 필드를 증가시켜요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `SetDoutSchedule`
