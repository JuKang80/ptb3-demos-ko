# Datapixx('GetAudioStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetAudioStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetAudioStatus') — 오디오 재생 상태 조회](../../docs/PsychHardware/Datapixx-GetAudioStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetAudioStatus');
```

다음과 같은 오디오 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `scheduleRunning`: 오디오 파형 재생 스케줄이 현재 실행 중이면 `1`, 정지 상태이면 `0`입니다.
- `scheduleOnset`: `StartAudioSchedule` 실행과 첫 번째 오디오 갱신 사이에 프로그래밍된 지연 시간(초)입니다.
- `scheduleRate`: 초당 샘플 수 단위의 오디오 샘플 레이트(sample rate)입니다.
- `lrMode`: 좌/우 귀(left/right ear) 갱신 모드입니다(자세한 내용은 `SetAudioSchedule` 참고).
- `volumeAudioOutLeft`: Audio Out 잭으로 라우팅되는 왼쪽 채널의 볼륨입니다.
- `volumeAudioOutRight`: Audio Out 잭으로 라우팅되는 오른쪽 채널의 볼륨입니다.
- `volumeSpeakerLeft`: 내장 스피커로 라우팅되는 왼쪽 채널의 볼륨입니다.
- `volumeSpeakerRight`: 내장 스피커로 라우팅되는 오른쪽 채널의 볼륨입니다.
- `bufferBaseAddress`: Datapixx 내부의 파형 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 파형 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: `SetAudioSchedule`에서 지정한 파형 데이터 버퍼에 들어가는 총 오디오 샘플 수입니다.
- `currentWriteFrame`: 다음 `WriteAudioBuffer` 스트리밍 호출에서 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 오디오 송신기(audio transmitter)가 현재 읽고 있는 버퍼 프레임입니다.
- `freeBufferFrames`: `numBufferFrames - (currentWriteFrame - currentReadFrame)`입니다. 스트리밍 오버플로(overflow)를 일으키지 않고 스트리밍 모드의 다음 `WriteAudioBuffer` 호출로 쓸 수 있는 최대 프레임 수입니다.
- `maxScheduleFrames`: `0`이 아닌 경우 스케줄을 자동으로 중지시키는 `currentReadFrame` 값입니다.
- `numStreamUnderflows`: `SetAudioSchedule` 이후 발생한 `WriteAudioBuffer` 스트리밍 언더플로(underflow) 횟수입니다. 자세한 내용은 `WriteAudioBuffer`를 참고하십시오.
- `numStreamOverflows`: `SetAudioSchedule` 이후 발생한 `WriteAudioBuffer` 스트리밍 오버플로 횟수입니다. 자세한 내용은 `WriteAudioBuffer`를 참고하십시오.

예시는 `DatapixxSimonGame` 및 `DatapixxAudio*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetAudioSchedule`, `StartAudioSchedule`, `StopAudioSchedule`, `WriteAudioBuffer`
