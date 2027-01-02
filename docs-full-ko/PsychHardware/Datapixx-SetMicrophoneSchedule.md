# Datapixx('SetMicrophoneSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetMicrophoneSchedule') — 오디오 입력 획득 스케줄 설정](../../docs/PsychHardware/Datapixx-SetMicrophoneSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetMicrophoneSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);
```

오디오 입력 수집(acquisition)을 위한 스케줄을 구성합니다.

- `scheduleOnset`: 스케줄 시작과 첫 번째 오디오 샘플 수집 사이에 원하는 지연 시간(배정밀도 초 단위, double precision seconds)입니다.
- `scheduleRate`: 연속되는 오디오 샘플이 수집되는 속도입니다. 값은 초당 샘플 수(samples/second) 단위로 지정하며 `8000`–`96000` 범위여야 합니다. 오디오 입력 시스템과 오디오 출력 시스템은 타이밍 리소스를 공유하므로, 동시에 실행하는 경우 반드시 동일한 속도로 설정해야 합니다. 구체적으로 `SetMicrophoneSchedule`은 여기에 전달된 것과 같은 값으로 오디오 출력 속도를 덮어쓰는 부작용(side effect)이 있습니다.
- `maxScheduleFrames`: 수집 데이터셋의 길이가 고정되어 미리 알려져 있는지에 따라 두 가지 모드로 동작합니다. 데이터셋 길이를 알고 있는 경우(예: 100000 샘플)에는 `maxScheduleFrames`에 그대로 `100000`을 전달하면 됩니다. 이 모드에서는 `StartMicrophoneSchedule`로 오디오 수집 스케줄을 시작한 뒤 `maxScheduleFrames`만큼 수집되면 스케줄이 자동으로 종료됩니다. 데이터셋 길이를 미리 알지 못하는 경우에는 `maxScheduleFrames`에 `0`을 전달합니다. 이 모드에서는 `StopMicrophoneSchedule`을 사용하여 수동으로 중지할 때까지 수집이 계속됩니다.
- `lrMode`: 마이크의 좌/우(Left/Right) 채널이 수집 스케줄 버퍼에 저장되는 방식을 지정합니다. 다음 값이 사용됩니다.
  - `0`: `MONO` — 왼쪽/오른쪽 데이터의 평균이 버퍼에 기록됩니다.
  - `1`: `LEFT` — 왼쪽 데이터만 버퍼에 기록됩니다.
  - `2`: `RIGHT` — 오른쪽 데이터만 버퍼에 기록됩니다.
  - `3`: `STEREO` — 왼쪽과 오른쪽 데이터가 모두 버퍼에 기록됩니다.
  `STEREO`를 선택하면 `ReadMicrophoneBuffer`에서 2행의 데이터가 반환됩니다.
- `bufferBaseAddress`: Datapixx 내부에서 수집된 데이터를 보관할 RAM 버퍼의 시작 주소를 지정합니다. `StartMicrophoneSchedule`을 호출한 뒤 `ReadMicrophoneBuffer`를 사용하여 이 주소에서 수집된 데이터를 업로드하십시오.
- `numBufferFrames`: Datapixx RAM에 있는 수집 버퍼의 원하는 크기를 지정합니다. 많은 응용 분야에서 Datapixx는 스트리밍 없이 전체 데이터셋을 수집할 수 있을 만큼 충분한 RAM을 갖추고 있습니다. 이러한 경우에는 `numBufferFrames`를 기본값인 `maxScheduleFrames` 그대로 둘 수 있습니다. Datapixx에는 보통 128 MB의 내부 RAM이 있으며, 이는 모든 I/O 하위 시스템(DAC/ADC/AUDIO 등) 간에 공유됩니다. `Datapixx('GetRamSize')`를 사용하여 시스템의 RAM 용량을 조회할 수 있습니다. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`인 경우, 수집 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 수집 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아갑니다(wrap back). 이러한 순환 버퍼(circular buffer) 효과는 임의로 긴 오디오 데이터셋을 수집하는 데 사용할 수 있습니다. `GetMicrophoneStatus`가 반환하는 `newBufferFrames`를 모니터링하고, 스트리밍 모드의 `ReadMicrophoneBuffer`를 사용하여 새로 수집된 데이터를 Datapixx RAM에서 호스트로 업로드하면 됩니다.

`StartMicrophoneSchedule`을 호출할 때마다 그에 앞서 반드시 `SetMicrophoneSchedule`을 호출해야 합니다(즉, `StartMicrophoneSchedule`을 여러 번 호출하는 경우 매번 각자 별도의 `SetMicrophoneSchedule` 호출이 필요합니다).

예시는 `DatapixxMicrophone*Demo` 및 `DatapixxAudioFeedbackDemo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetMicrophoneSource`, `GetMicrophoneGroupDelay`, `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`, `ReadMicrophoneBuffer`
