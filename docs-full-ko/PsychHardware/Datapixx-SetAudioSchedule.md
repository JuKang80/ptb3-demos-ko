# Datapixx('SetAudioSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetAudioSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetAudioSchedule') — 자율 오디오 파형 재생 스케줄 설정](../../docs/PsychHardware/Datapixx-SetAudioSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetAudioSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=16e6] [, numBufferFrames=maxScheduleFrames]);
```

자율적인(autonomous) 오디오 파형 재생을 위한 스케줄을 구성합니다.

- `scheduleOnset`: 스케줄 시작과 첫 번째 오디오 파형 샘플이 재생되는 시점 사이에 원하는 지연 시간(배정밀도 초 단위)입니다.
- `scheduleRate`: 연속적인 파형 샘플이 오디오 송신기로 전송되는 속도입니다. 값은 초당 샘플 수(samples/second)로 주어지며 `8000`–`96000` 범위여야 합니다.
- `maxScheduleFrames`: 전체 파형의 길이가 고정되어 알려져 있는지 여부에 따라 두 가지 모드가 있습니다. 파형 길이를 알고 있는 경우(예: 100000 샘플), `maxScheduleFrames`에 그대로 `100000`을 전달하십시오. 이 모드에서는 `StartAudioSchedule`로 오디오 파형 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 종료됩니다. 파형 길이를 미리 알 수 없는 경우 `maxScheduleFrames`에 `0`을 전달하십시오. 이 모드에서는 `StopAudioSchedule`을 사용하여 스케줄을 수동으로 중지할 때까지 파형 재생이 계속됩니다.
- `lrMode`: 파형 버퍼로부터 왼쪽/오른쪽 귀를 어떻게 업데이트할지 지정합니다. 다음 값을 사용합니다.
  - `0`: `MONO`, 각 오디오 스케줄 데이터 항목이 왼쪽 귀와 오른쪽 귀 모두로 전달됩니다.
  - `1`: `LEFT`, 각 오디오 스케줄 데이터 항목이 왼쪽 귀로만 전달됩니다.
  - `2`: `RIGHT`, 각 오디오 스케줄 데이터 항목이 오른쪽 귀로만 전달됩니다.
  - `3`: `STEREO`, 오디오 데이터 쌍이 왼쪽/오른쪽 귀로 전달됩니다.
  `STEREO`를 선택한 경우 `WriteAudioBuffer`에서 2개 행의 데이터를 다운로드해야 합니다.
- `bufferBaseAddress`: Datapixx 내부에 파형 데이터를 보관하는 RAM 버퍼의 시작 주소를 지정합니다. `StartAudioSchedule`을 호출하기 전에 `WriteAudioBuffer`를 사용하여 오디오 파형 데이터를 이 주소로 다운로드하십시오.
- `numBufferFrames`: Datapixx RAM 내 파형 버퍼의 크기를 지정합니다. 많은 응용 프로그램에서 Datapixx는 재생을 시작하기 전에 `WriteAudioBuffer`로 여러 개의 완전한 파형을 다운로드할 수 있을 만큼 충분한 RAM을 보유하고 있습니다. 이러한 경우에는 `numBufferFrames`를 기본값인 `maxScheduleFrames`로 둘 수 있습니다. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면, 파형 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 파형 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아갑니다(wrap). 이러한 순환 버퍼(circular buffer) 효과를 사용하면 임의의 길이로 긴 파형을 오디오 스케줄로 스트리밍할 수 있습니다. `GetAudioStatus`가 반환하는 `freeBufferFrames`를 모니터링하면서 스트리밍 모드의 `WriteAudioBuffer`를 사용하여 이미 재생된 버퍼 공간에 새 파형 데이터를 추가하면 됩니다. 순환 버퍼 효과는 주기적인 파형을 매우 효율적으로 구현하는 데에도 사용할 수 있습니다. 긴 주기적 톤버스트(toneburst)에 파형의 단일 주기만 채워진 작은 버퍼를 할당할 수 있습니다. 주기적 파형은 연속적으로 재생되며, 파형 버퍼에 대한 모든 `WriteAudioBuff` 호출은 생성되는 파형을 즉시 업데이트합니다.

모든 `StartAudioSchedule` 호출 앞에는 반드시 `SetAudioSchedule` 호출이 선행되어야 한다는 점에 유의하십시오(즉, `StartAudioSchedule`을 여러 번 호출할 때는 매번 별도의 `SetAudioSchedule` 호출이 필요합니다).

스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현된다는 점에 유의하십시오.

예시는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `WriteAudioBuffer`, `GetAudioGroupDelay`, `StartAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
