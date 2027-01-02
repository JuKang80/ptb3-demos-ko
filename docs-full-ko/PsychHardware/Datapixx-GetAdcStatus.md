# Datapixx('GetAdcStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAdcStatus') — ADC 수집 상태 조회](../../docs/PsychHardware/Datapixx-GetAdcStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetAdcStatus');
```

다음과 같은 ADC 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `dacAdcLoopback`: ADC 입력이 내부적으로 DAC 출력에 의해 구동되고 있으면 `1`, 실제 아날로그 입력을 보고하고 있으면 `0`입니다.
- `freeRunning`: ADC 하드웨어가 연속 샘플링 중이면 `1`, ADC 수집 스케줄 틱(tick)에서만 샘플링하면 `0`입니다.
- `scheduleRunning`: 아날로그 수집 스케줄이 현재 실행 중이면 `1`, 정지 상태이면 `0`입니다.
- `scheduleOnset`: `StartAdcSchedule` 실행과 첫 번째 ADC 샘플 수집 사이에 프로그래밍된 지연 시간(초)입니다.
- `scheduleRate`: 이후 ADC 샘플들이 수집되는 속도입니다.
- `scheduleRateUnits`: `scheduleRate`의 프로그래밍된 단위입니다.
  - `1`: 초당 샘플 수(samples per second)
  - `2`: 비디오 프레임당 샘플 수(samples per video frame)
  - `3`: 샘플당 초(seconds per sample)
- `numChannels`: 수집하도록 스케줄된 ADC 채널 수입니다.
- `chanSelString`: ADC 채널당 하나의 선택 상태 문자가 들어 있는 문자열입니다. 채널이 스케줄되지 않은 경우 문자는 `'-'`이며, 그렇지 않으면 상태 문자는 해당 채널 번호입니다(예: `'01234567--------'`는 채널 0–7은 수집 버퍼에 저장되지만 채널 8–15는 저장되지 않음을 의미합니다).
- `chanRefString`: ADC 채널당 하나의 기준(reference) 상태 문자가 들어 있는 문자열입니다.
  - `'-'`: 접지 기준 단일 종단(single ended, referenced to ground)
  - `'D'`: 인접 채널 기준 완전 차동(fully differential, referenced to adjacent channel)
  - `'0'`: `REF0` 기준 차동(differential, referenced to REF0)
  - `'1'`: `REF1` 기준 차동(differential, referenced to REF1)
- `bufferBaseAddress`: Datapixx 내부의 수집 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 수집 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: 수집 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음에 수집될 ADC 샘플이 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 다음 `ReadAdcBuffer` 스트리밍 호출에서 읽게 될 버퍼 프레임입니다.
- `newBufferFrames`: `currentWriteFrame - currentReadFrame`입니다. 스트리밍 언더플로(underflow)를 일으키지 않고 스트리밍 모드의 다음 `ReadAdcBuffer` 호출로 읽을 수 있는 최대 프레임 수입니다.
- `maxScheduleFrames`: `0`이 아닌 경우 스케줄을 자동으로 중지시키는 `currentWriteFrame` 값입니다.
- `numStreamUnderflows`: `SetAdcSchedule` 이후 발생한 `ReadAdcBuffer` 스트리밍 언더플로 횟수입니다. 자세한 내용은 `ReadAdcBuffer`를 참고하십시오.
- `numStreamOverflows`: `SetAdcSchedule` 이후 발생한 `ReadAdcBuffer` 스트리밍 오버플로(overflow) 횟수입니다. 자세한 내용은 `ReadAdcBuffer`를 참고하십시오.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetAdcSchedule`, `StartAdcSchedule`, `StopAdcSchedule`, `ReadAdcBuffer`
