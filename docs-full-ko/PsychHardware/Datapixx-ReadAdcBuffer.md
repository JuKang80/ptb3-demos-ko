# Datapixx('ReadAdcBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-ReadAdcBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('ReadAdcBuffer') — ADC 수집 버퍼 데이터 읽기](../../docs/PsychHardware/Datapixx-ReadAdcBuffer.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[bufferData, bufferTimetags, underflow, overflow] = Datapixx('ReadAdcBuffer', numFrames [, bufferAddress]);
```

Datapixx 내부 수집 버퍼(acquisition buffer)에서 로컬 호스트로 ADC 데이터를 업로드합니다.

- `numFrames`: 업로드할 수집 프레임 수입니다. 스트리밍 애플리케이션에서는 `numFrames`가 `GetAdcStatus`에서 반환하는 `newBufferFrames`를 초과하지 않아야 합니다. `numFrames`를 기존 `bufferData` 출력 인수의 크기에 맞추면 동적 메모리 할당 오버헤드를 줄일 수 있습니다.
- `bufferAddress`: 버퍼링된 데이터가 저장된 Datapixx RAM의 바이트 주소입니다. 이 인수를 지정하지 않으면 마지막 `SetAdcSchedule` 호출에 전달된 `bufferBaseAddress` 값을 사용합니다. `bufferAddress`에 `-1`을 지정하면 마지막 `SetAdcSchedule` 호출에서 정의된 버퍼로부터 데이터를 스트리밍합니다.
- `bufferData`: 수집된 ADC 전압의 2차원 행렬입니다. 행렬의 각 행(row)은 하나의 ADC 채널에 대해 수집된 데이터를 담습니다. 행렬의 각 열(column)은 각 ADC 채널에 대한 하나의 수집 데이터 값을 담습니다. `ReadAdcBuffer`는 반환할 채널 수가 마지막 `SetAdcSchedule` 호출에 전달된 채널 수와 같다고 가정합니다.
- `bufferTimetags`: 수집 타임태그(timetag)의 행 벡터입니다. `bufferData`의 각 수집 프레임마다 하나의 타임태그가 있습니다. 타임태그는 Datapixx 전원이 켜진 이후의 배정밀도(double precision) 초 단위입니다.
- `underflow` 또는 `overflow`: `ReadAdcBuffer` 스트리밍 호출이 데이터를 너무 빠르게 또는 너무 느리게 읽으면 `1`로 설정됩니다. `bufferAddress`에 `-1`을 전달하면 `ReadAdcBuffer`는 원형 버퍼(circular buffer)에서 연속 수집 데이터를 스트리밍합니다. 스트리밍 수집에서는 수집된 데이터가 수집 버퍼를 오버플로(overflow)시키지 않으면서도, 업로드되는 데이터 프레임이 항상 수집 프레임보다 뒤에 유지되도록 해야 합니다. `GetAdcStatus`가 반환하는 `newBufferFrames` 필드는 `ReadAdcBuffer`가 읽을 수 있는 최대 프레임 수를 나타냅니다. 이 수보다 많은 프레임을 읽으면 언더플로(underflow)가 발생하며 수집 데이터에 오류가 생깁니다. 스트리밍 데이터를 충분히 빠르게 읽지 않아 `newBufferFrames`가 버퍼 크기(`SetAdcSchedule`에 전달된 `numBufferFrames`)를 초과하면 오버플로가 발생하여 데이터가 손실됩니다. `underflow`/`overflow` 플래그를 반환하는 것 외에도, `GetAdcStatus`가 반환하는 `numStreamUnderflows`/`numStreamOverflows` 필드가 증가합니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetAdcSchedule`, `StartAdcSchedule`, `StopAdcSchedule`, `GetAdcStatus`
