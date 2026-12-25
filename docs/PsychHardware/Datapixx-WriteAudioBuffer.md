# Datapixx('WriteAudioBuffer') — 오디오 데이터를 Datapixx 버퍼로 다운로드

- 원문: https://psychtoolbox.org/docs/Datapixx-WriteAudioBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[nextBufferAddress, underflow, overflow] = Datapixx('WriteAudioBuffer', bufferData [, bufferAddress=16e6]);`

로컬 호스트에서 Datapixx 내부 파형 버퍼로 오디오 데이터를 다운로드해요.

- `bufferData`는 -1에서 +1 범위의 오디오 파형 데이터를 담은 2차원 행렬이에요. 첫 행은 왼쪽 귀, 둘째 행은 오른쪽 귀 데이터를 담아요. 모노 데이터셋은 행이 하나만 있어요.
- `bufferAddress`는 버퍼가 시작될 Datapixx RAM의 바이트 주소예요. `bufferAddress`에 -1을 지정하면 `bufferData`가 `SetAudioSchedule`에서 마지막으로 정의되고, `bufferAddress`를 -1로 설정하지 않은 `WriteAudioBuffer` 호출로 초기화된 버퍼의 끝에 스트리밍돼요.
- `nextBufferAddress`는 `bufferData`를 다운로드한 뒤의 다음 Datapixx 주소예요. 한 파형에서 반환된 `nextBufferAddress`를 다음 파형의 `bufferAddress`로 넘기면 여러 오디오 파형을 연속으로 다운로드할 수 있어요. Datapixx는 보통 모든 입출력 하위 시스템(DAC/ADC/AUDIO 등)이 공유하는 128MB 내부 RAM을 갖고 있어요. 시스템의 RAM 양은 `Datapixx('GetRamSize')`로 조회할 수 있어요.
- 스트리밍 `WriteAudioBuffer` 호출이 데이터를 너무 적게 또는 너무 많이 공급하면 `underflow`나 `overflow`가 1로 설정돼요. `bufferAddress`에 -1을 넘기면 `WriteAudioBuffer`는 연속 파형 데이터를 순환 버퍼로 스트리밍해요. 스트리밍 재생에서는 제공된 데이터가 항상 재생 위치보다 앞서 있으면서도, 재생 버퍼에 들어갈 수 있는 양보다 많지 않게 해야 해요. `GetAudioStatus`가 반환하는 `freeBufferFrames` 필드는 `WriteAudioBuffer`로 쓸 수 있는 최대 열 수를 나타내요. 이보다 많은 프레임을 쓰면 오버플로가 일어나 생성된 파형에 글리치가 생겨요. 스트리밍 데이터를 충분히 빨리 공급하지 않으면 옛 데이터가 재생돼 역시 글리치가 생겨요. 언더플로/오버플로 플래그를 반환하는 것 외에도, 이런 오류는 `GetAudioStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드를 증가시켜요.

예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetAudioSchedule`
