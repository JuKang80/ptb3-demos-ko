# Datapixx('WriteDacBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-WriteDacBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('WriteDacBuffer') — DAC 파형 버퍼 다운로드](../../docs/PsychHardware/Datapixx-WriteDacBuffer.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[nextBufferAddress, underflow, overflow] = Datapixx('WriteDacBuffer', bufferData [, bufferAddress=0] [, channelList=[0:numChannels-1]]);
```

로컬 호스트의 DAC 데이터를 Datapixx 내부 파형 버퍼로 다운로드합니다.

- `bufferData`: DAC 파형 전압으로 이루어진 2D 행렬입니다. 행렬의 각 행은 하나의 DAC 채널에 대한 샘플 데이터를 담습니다. 행렬의 각 열은 각 DAC 채널에 대한 1개의 샘플을 담습니다.
- `bufferAddress`: 버퍼가 시작될 Datapixx RAM 내 바이트 주소입니다. `bufferAddress`에 -1을 지정하면, `SetDacSchedule`에서 마지막으로 정의되고 `bufferAddress`가 -1이 아닌 값으로 `WriteDacBuffer`를 호출하여 초기화된 버퍼의 끝부분으로 `bufferData`가 스트리밍됩니다.
- `nextBufferAddress`: `bufferData`가 다운로드된 다음의 Datapixx 주소입니다. 한 파형에서 반환된 `nextBufferAddress`를 다음 파형의 `bufferAddress`로 전달하여 여러 개의 연속된 파형을 다운로드할 수 있습니다. Datapixx는 일반적으로 모든 I/O 서브시스템(DAC/ADC/AUDIO 등)이 공유하는 128 MB의 내부 RAM을 갖추고 있습니다. `Datapixx('GetRamSize')`를 사용하여 시스템의 RAM 용량을 조회할 수 있습니다.
- `channelList`: 파형 버퍼의 대상이 될 DAC 채널의 선택적 목록입니다. `channelList`는 배정밀도(double precision) `bufferData`를 이진 DAC 데이터로 변환하기 위해 DAC 전압 범위를 조회하는 용도로만 사용됩니다. `channelList`의 기본값은 `[0:numChannels-1]`이며, 여기서 `numChannels`는 `bufferData`의 행 개수입니다.
- `underflow` 또는 `overflow`: `WriteDacBuffer`에 대한 스트리밍 호출이 데이터를 부족하게 공급하거나 너무 많이 공급할 경우 1로 설정됩니다. `bufferAddress`로 -1 값이 전달되면 `WriteDacBuffer`는 연속 파형 데이터를 순환 버퍼(circular buffer)로 스트리밍합니다. 스트리밍 재생에서는 재생 버퍼에 들어갈 수 있는 양을 초과하여 데이터를 공급하지 않으면서도, 공급된 데이터가 항상 재생 위치보다 앞서 있도록 유지해야 합니다. `GetDacStatus`가 반환하는 `freeBufferFrames` 필드는 `WriteDacBuffer`로 쓸 수 있는 최대 프레임 수를 나타냅니다. 이 프레임 수보다 많이 쓰면 오버플로(overflow)가 발생하여 생성되는 파형에 글리치(glitch)가 생깁니다. 스트리밍 데이터가 충분히 빠르게 공급되지 않으면 이전 데이터가 재생되어 역시 글리치가 발생합니다. 이러한 오류는 `underflow`/`overflow` 플래그를 반환할 뿐 아니라, `GetDacStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드를 증가시킵니다.

예시는 `DatapixxDac*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDacSchedule`
