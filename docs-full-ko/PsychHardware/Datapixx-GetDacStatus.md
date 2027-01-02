# Datapixx('GetDacStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDacStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDacStatus') — DAC 파형 재생 상태 조회](../../docs/PsychHardware/Datapixx-GetDacStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetDacStatus');
```

다음과 같은 DAC 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `scheduleRunning`: DAC 파형 재생 스케줄이 현재 실행 중이면 `1`, 정지 상태이면 `0`입니다.
- `scheduleOnset`: `StartDacSchedule` 실행과 첫 번째 DAC 갱신 사이에 프로그래밍된 지연 시간(초)입니다.
- `scheduleRate`: 생성되는 파형이 샘플링되는 속도입니다.
- `scheduleRateUnits`: `scheduleRate`의 프로그래밍된 단위입니다.
  - `1`: 초당 샘플 수(samples per second)
  - `2`: 비디오 프레임당 샘플 수(samples per video frame)
  - `3`: 샘플당 초(seconds per sample)
- `numChannels`: 스케줄과 버퍼에 포함된 DAC 채널 수입니다.
- `channelString`: DAC 채널당 하나의 상태 문자가 들어 있는 문자열입니다. 채널이 스케줄되지 않은 경우 문자는 `'-'`이며, 그렇지 않으면 상태 문자는 해당 채널 번호입니다(예: `'0--3'`은 채널 0과 3이 스케줄되었음을 의미합니다).
- `bufferBaseAddress`: Datapixx 내부의 파형 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 파형 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: `SetDacSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음 `WriteDacBuffer` 스트리밍 호출에서 기록될 버퍼 프레임입니다.
- `currentReadFrame`: DAC들이 현재 읽고 있는 버퍼 프레임입니다.
- `freeBufferFrames`: `numBufferFrames - (currentWriteFrame - currentReadFrame)`입니다. 스트리밍 오버플로(overflow)를 일으키지 않고 스트리밍 모드의 다음 `WriteDacBuffer` 호출로 쓸 수 있는 최대 프레임 수입니다.
- `maxScheduleFrames`: `0`이 아닌 경우 스케줄을 자동으로 중지시키는 `currentReadFrame` 값입니다.
- `numStreamUnderflows`: `SetDacSchedule` 이후 발생한 `WriteDacBuffer` 스트리밍 언더플로(underflow) 횟수입니다. 자세한 내용은 `WriteDacBuffer`를 참고하십시오.
- `numStreamOverflows`: `SetDacSchedule` 이후 발생한 `WriteDacBuffer` 스트리밍 오버플로 횟수입니다. 자세한 내용은 `WriteDacBuffer`를 참고하십시오.

예시는 `DatapixxDac*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDacSchedule`, `StartDacSchedule`, `StopDacSchedule`, `WriteDacBuffer`
