# Datapixx('GetMicrophoneStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetMicrophoneStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetMicrophoneStatus') — 오디오 입력 상태 조회](../../docs/PsychHardware/Datapixx-GetMicrophoneStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetMicrophoneStatus');
```

다음과 같은 오디오 입력 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `source`: 오디오 입력 소스입니다.
  - `0`: 아직 `SetMicrophoneSource`로 설정되지 않음
  - `1`: 고임피던스(high impedance) "MIC IN" 잭
  - `2`: 라인 레벨(line level) "Audio IN" 잭
- `gain`: `SetMicrophoneSource`로 설정된 입력 오디오 증폭률입니다.
- `audioLoopback`: 오디오 입력이 내부적으로 오디오 출력에 의해 구동되고 있으면 `1`, 외부 입력 잭의 소리를 디코딩하고 있으면 `0`입니다.
- `scheduleRunning`: 오디오 수집 스케줄이 현재 실행 중이면 `1`, 정지 상태이면 `0`입니다.
- `scheduleOnset`: `StartMicrophoneSchedule` 실행과 첫 번째 오디오 샘플 수집 사이에 프로그래밍된 지연 시간(초)입니다.
- `scheduleRate`: 초당 샘플 수 단위의 오디오 샘플 레이트(sample rate)입니다.
- `lrMode`: 좌/우 귀(left/right ear) 수집 모드입니다(자세한 내용은 `SetMicrophoneSchedule` 참고).
- `bufferBaseAddress`: Datapixx 내부의 수집 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 수집 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: 수집 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음에 수집될 오디오 샘플이 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 다음 `ReadMicrophoneBuffer` 스트리밍 호출에서 읽게 될 버퍼 프레임입니다.
- `newBufferFrames`: `currentWriteFrame - currentReadFrame`입니다. 스트리밍 언더플로(underflow)를 일으키지 않고 스트리밍 모드의 다음 `ReadMicrophoneBuffer` 호출로 읽을 수 있는 최대 프레임 수입니다.
- `maxScheduleFrames`: `0`이 아닌 경우 스케줄을 자동으로 중지시키는 `currentWriteFrame` 값입니다.
- `numStreamUnderflows`: `SetMicrophoneSchedule` 이후 발생한 `ReadMicrophoneBuffer` 스트리밍 언더플로 횟수입니다. 자세한 내용은 `ReadMicrophoneBuffer`를 참고하십시오.
- `numStreamOverflows`: `SetMicrophoneSchedule` 이후 발생한 `ReadMicrophoneBuffer` 스트리밍 오버플로(overflow) 횟수입니다. 자세한 내용은 `ReadMicrophoneBuffer`를 참고하십시오.

예시는 `DatapixxMicrophone*Demo` 및 `DatapixxAudioFeedbackDemo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetMicrophoneSchedule`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `ReadMicrophoneBuffer`
