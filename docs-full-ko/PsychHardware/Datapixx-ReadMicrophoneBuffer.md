# Datapixx('ReadMicrophoneBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-ReadMicrophoneBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('ReadMicrophoneBuffer') — 오디오 입력 버퍼 데이터 읽기](../../docs/PsychHardware/Datapixx-ReadMicrophoneBuffer.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[bufferData, underflow, overflow] = Datapixx('ReadMicrophoneBuffer', numFrames [, bufferAddress]);
```

Datapixx 내부 수집 버퍼에서 로컬 호스트로 오디오 입력 데이터를 업로드합니다.

- `numFrames`: 업로드할 수집 프레임 수입니다. 스트리밍 응용 프로그램에서는 `numFrames`가 `GetMicrophoneStatus`가 반환하는 `newBufferFrames`를 초과해서는 안 됩니다. 기존 `bufferData` 출력 인자의 크기에 `numFrames`를 맞추면 동적 메모리 할당 오버헤드를 줄일 수 있습니다.
- `bufferAddress`: 버퍼링된 데이터가 저장된 Datapixx RAM의 바이트 주소입니다. 이 인자를 제공하지 않으면 마지막 `SetMicrophoneSchedule` 호출에 전달된 `bufferBaseAddress` 값을 사용합니다. `bufferAddress`에 `-1`을 지정하면 마지막 `SetMicrophoneSchedule` 호출에서 정의된 버퍼로부터 데이터가 스트리밍됩니다.
- `bufferData`: `-1`에서 `+1` 범위의 수집된 오디오 입력 데이터를 담은 2D 행렬입니다. 행렬의 첫 번째 행은 왼쪽 귀 데이터를, 두 번째 행은 오른쪽 귀 데이터를 담고 있습니다. 스테레오가 아닌 데이터셋은 단일 행만 가집니다. `ReadMicrophoneBuffer`는 반환할 채널 수가 마지막 `SetMicrophoneSchedule` 호출의 `lrMode`에서 지정된 채널 수와 같다고 가정합니다.
- `underflow` 또는 `overflow`: `ReadMicrophoneBuffer`의 스트리밍 호출이 데이터를 너무 빠르게 또는 너무 느리게 읽으면 `1`로 설정됩니다. `bufferAddress`에 `-1`을 전달하면 `ReadMicrophoneBuffer`는 순환 버퍼(circular buffer)에서 연속 수집 데이터를 스트리밍합니다. 스트리밍 수집에서는 수집된 데이터가 수집 버퍼를 오버플로(overflow)하지 않도록 하면서 업로드되는 데이터 프레임이 항상 수집 프레임보다 뒤에 있도록 보장해야 합니다. `GetMicrophoneStatus`가 반환하는 `newBufferFrames` 필드는 `ReadMicrophoneBuffer`로 읽을 수 있는 최대 프레임 수를 나타냅니다. 이 프레임 수보다 많이 읽으면 언더플로(underflow)가 발생하며 수집된 데이터에 오류가 생깁니다. 스트리밍 데이터를 충분히 빠르게 읽지 않아 `newBufferFrames`가 버퍼 크기(`SetMicrophoneSchedule`에 전달된 `numBufferFrames`)를 초과하면 오버플로가 발생하여 데이터가 손실됩니다. `underflow`/`overflow` 플래그를 반환하는 것 외에도 `GetMicrophoneStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드가 증가합니다.

예시는 `DatapixxMicrophone*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetMicrophoneSchedule`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`
