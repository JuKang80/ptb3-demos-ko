# Datapixx('ReadMicrophoneBuffer') — 획득한 오디오 입력 데이터 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-ReadMicrophoneBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[bufferData, underflow, overflow] = Datapixx('ReadMicrophoneBuffer', numFrames [, bufferAddress]);`

Datapixx 내부 획득 버퍼의 오디오 입력 데이터를 로컬 호스트로 업로드해요.

- `numFrames`는 업로드할 획득 프레임 수예요. 스트리밍 응용에서는 `numFrames`가 `GetMicrophoneStatus`가 반환하는 `newBufferFrames`를 넘으면 안 돼요. `numFrames`를 기존 `bufferData` 출력 인자 크기에 맞추면 동적 메모리 할당 오버헤드를 줄일 수 있어요.
- `bufferAddress`는 버퍼링된 데이터가 있는 Datapixx RAM 바이트 주소예요. 이 인자를 주지 않으면 마지막 `SetMicrophoneSchedule` 호출에 넘긴 `bufferBaseAddress` 값을 써요. `bufferAddress`에 -1을 지정하면 마지막 `SetMicrophoneSchedule` 호출에서 정의한 버퍼에서 스트리밍해요.
- `bufferData`는 -1~+1 범위의 획득 오디오 입력 데이터 2차원 행렬이에요. 행렬 첫 행은 왼쪽 귀 데이터, 둘째 행은 오른쪽 귀 데이터를 담아요. 스테레오가 아닌 데이터셋은 행이 하나만 있어요. `ReadMicrophoneBuffer`는 반환할 채널 수가 마지막 `SetMicrophoneSchedule` 호출의 `lrMode`로 지정한 채널 수와 같다고 가정해요.
- `underflow`나 `overflow`는 스트리밍 `ReadMicrophoneBuffer` 호출이 데이터를 너무 빨리 또는 너무 느리게 읽으면 1로 설정돼요. `bufferAddress`에 -1을 넘기면 `ReadMicrophoneBuffer`는 순환 버퍼에서 연속 획득 데이터를 스트리밍해요. 스트리밍 획득에서는 업로드한 데이터 프레임이 항상 획득 프레임 뒤에 머물러야 하고, 획득 데이터가 획득 버퍼를 넘치게 하면 안 돼요. `GetMicrophoneStatus`가 반환하는 `newBufferFrames` 필드는 `ReadMicrophoneBuffer`로 읽을 수 있는 최대 프레임 수를 나타내요. 이보다 많이 읽으면 언더플로가 일어나 획득 데이터에 오류가 생겨요. 스트리밍 데이터를 충분히 빨리 읽지 않아 `newBufferFrames`가 버퍼 크기(`SetMicrophoneSchedule`에 넘긴 `numBufferFrames`)를 넘으면 오버플로가 일어나 데이터가 유실돼요. 언더플로/오버플로 플래그 반환에 더해 `GetMicrophoneStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드도 증가해요.

예제는 `DatapixxMicrophone*Demo` 파일들을 보세요.

같이 보기: `SetMicrophoneSchedule`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`
