# Datapixx('WriteDacBuffer') — DAC 파형 버퍼 다운로드

- 원문: https://psychtoolbox.org/docs/Datapixx-WriteDacBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 인자·스트리밍 설명 전부)

`[nextBufferAddress, underflow, overflow] = Datapixx('WriteDacBuffer', bufferData [, bufferAddress=0] [, channelList=[0:numChannels-1]])` — 로컬 호스트에서 Datapixx 내부 파형 버퍼로 DAC 데이터를 내려받아요.

- `bufferData`는 DAC 파형 전압의 2차원 행렬이에요. 각 행에는 DAC 채널 하나의 샘플 데이터가, 각 열에는 DAC 채널별 샘플 하나씩이 들어 있어요.
- `bufferAddress`는 버퍼가 시작될 Datapixx RAM의 바이트 주소예요. -1을 지정하면 `bufferData`가 마지막으로 `SetDacSchedule`에서 정의되고, `bufferAddress`를 -1로 두지 않은 `WriteDacBuffer` 호출로 초기화된 버퍼의 끝에 스트리밍돼요.
- `nextBufferAddress`는 `bufferData`를 내려받은 뒤의 다음 Datapixx 주소예요. 한 파형에서 반환된 `nextBufferAddress`를 다음 파형의 `bufferAddress`로 넘기면 연속된 파형 여러 개를 내려받을 수 있어요. Datapixx에는 보통 모든 입출력 하위 시스템(DAC/ADC/AUDIO 등)이 공유하는 128 MB 내부 RAM이 있어요. 자기 시스템의 RAM 양은 `Datapixx('GetRamSize')`로 조회할 수 있어요.
- `channelList`는 파형 버퍼가 대상으로 삼을 DAC 채널의 선택 목록이에요. 배정밀도 `bufferData`를 이진 DAC 데이터로 바꿀 때 DAC 전압 범위를 찾는 용도로만 써요. 기본값은 `[0:numChannels-1]`이고, 여기서 `numChannels`는 `bufferData`의 행 수예요.
- 스트리밍 호출이 데이터를 너무 적게 또는 너무 많이 공급하면 `underflow`나 `overflow`가 1로 설정돼요. `bufferAddress`에 -1을 넘기면 `WriteDacBuffer`는 원형 버퍼(circular buffer)에 연속 파형 데이터를 스트리밍하는 거예요. 스트리밍 재생에서는 공급 데이터가 재생 위치보다 항상 앞서 있으면서도 재생 버퍼에 들어갈 수 있는 양을 넘지 않게 해야 해요. `GetDacStatus`가 반환하는 `freeBufferFrames` 필드는 `WriteDacBuffer`로 쓸 수 있는 최대 프레임 수를 알려줘요. 이보다 많이 쓰면 오버플로가 일어나 생성 파형에 글리치(glitch)가 생기고, 스트리밍 데이터를 충분히 빨리 공급하지 못하면 옛 데이터가 재생돼 역시 글리치가 생겨요. 이 오류들은 underflow/overflow 플래그를 반환하는 데 더해 `GetDacStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드도 증가시켜요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `SetDacSchedule`
