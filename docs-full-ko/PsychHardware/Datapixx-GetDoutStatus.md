# Datapixx('GetDoutStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDoutStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDoutStatus') — 디지털 출력 상태 조회](../../docs/PsychHardware/Datapixx-GetDoutStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetDoutStatus');
```

다음과 같은 디지털 출력 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `buttonSchedules`: DIN 버튼 누름이 자동 DOUT 스케줄을 시작하도록 설정되어 있으면 `1`입니다.
- `backlightPulse`: LCD 백라이트 LED 활성화가 `DOUT15`에 의해 게이팅(gating)되고 있으면 `1`입니다.
- `scheduleRunning`: 디지털 출력 파형 재생 스케줄이 현재 실행 중이면 `1`, 정지 상태이면 `0`입니다.
- `scheduleOnset`: `StartDoutSchedule` 실행과 첫 번째 TTL 출력 갱신 사이에 프로그래밍된 지연 시간(초)입니다.
- `scheduleRate`: 생성되는 파형이 샘플링되는 속도입니다.
- `scheduleRateUnits`: `scheduleRate`의 프로그래밍된 단위입니다.
  - `1`: 초당 샘플 수(samples per second)
  - `2`: 비디오 프레임당 샘플 수(samples per video frame)
  - `3`: 샘플당 초(seconds per sample)
- `bufferBaseAddress`: Datapixx 내부의 파형 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 파형 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: `SetDoutSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음 `WriteDoutBuffer` 스트리밍 호출에서 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 디지털 출력으로 현재 전송되고 있는 버퍼 프레임입니다.
- `freeBufferFrames`: `numBufferFrames - (currentWriteFrame - currentReadFrame)`입니다. 스트리밍 오버플로(overflow)를 일으키지 않고 스트리밍 모드의 다음 `WriteDoutBuffer` 호출로 쓸 수 있는 최대 프레임 수입니다.
- `maxScheduleFrames`: `0`이 아닌 경우 스케줄을 자동으로 중지시키는 `currentReadFrame` 값입니다.
- `numStreamUnderflows`: `SetDoutSchedule` 이후 발생한 `WriteDoutBuffer` 스트리밍 언더플로(underflow) 횟수입니다. 자세한 내용은 `WriteDoutBuffer`를 참고하십시오.
- `numStreamOverflows`: `SetDoutSchedule` 이후 발생한 `WriteDoutBuffer` 스트리밍 오버플로 횟수입니다. 자세한 내용은 `WriteDoutBuffer`를 참고하십시오.

예시는 `DatapixxDout*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDoutSchedule`, `StartDoutSchedule`, `StopDoutSchedule`, `WriteDoutBuffer`
