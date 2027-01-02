# Datapixx('SetAdcSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetAdcSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetAdcSchedule') — ADC 수집 스케줄 설정](../../docs/PsychHardware/Datapixx-SetAdcSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetAdcSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, channelList=0] [, bufferBaseAddress=4e6] [, numBufferFrames=maxScheduleFrames]);
```

자율적인(autonomous) ADC 아날로그 신호 수집을 위한 스케줄을 구성합니다.

- `scheduleOnset`: 스케줄 시작과 첫 번째 ADC 샘플 수집 사이에 원하는 지연 시간(배정밀도 초 단위)입니다.
- `scheduleRate`: ADC가 연속적인 샘플을 수집하는 속도입니다. `scheduleRate`는 두 가지 형식을 가집니다. 단일 숫자이거나 2개 요소의 배열일 수 있습니다. 단일 숫자인 경우 초당 정수 샘플 수(samples/second)를 지정합니다. 2개 요소의 배열인 경우 첫 번째 요소는 속도를 지정하고 두 번째 요소는 속도의 단위를 지정합니다.
  - `units = 1`: 속도를 초당 정수 샘플 수(samples/second)로 해석합니다.
  - `units = 2`: 속도를 비디오 프레임당 정수 샘플 수(samples/video frame)로 해석합니다.
  - `units = 3`: 속도를 샘플당 배정밀도 초(seconds/sample, 샘플 주기)로 해석합니다.
  선택한 실제 형식과 관계없이 결과 샘플링 속도는 `200 kHz`를 초과할 수 없습니다.
- `maxScheduleFrames`: 수집 데이터셋의 길이가 고정되어 알려져 있는지 여부에 따라 두 가지 모드가 있습니다. 데이터셋 길이를 알고 있는 경우(예: 100000 샘플), `maxScheduleFrames`에 그대로 `100000`을 전달하십시오. 이 모드에서는 `StartAdcSchedule`로 ADC 수집 스케줄을 시작한 뒤 `maxScheduleFrames`만큼 수집되면 스케줄이 자동으로 종료됩니다. 데이터셋 길이를 미리 알 수 없는 경우 `maxScheduleFrames`에 `0`을 전달하십시오. 이 모드에서는 `StopAdcSchedule`을 사용하여 스케줄을 수동으로 중지할 때까지 수집이 계속됩니다.
- `channelList`: 수집 버퍼에 저장할 ADC 채널과 수집되는 각 전압에 사용할 차동 전압 기준(differential voltage reference)을 담은 2D 행렬입니다. 행렬의 첫 번째 행에는 `0`부터 `GetAdcNumChannels - 1` 범위의 정수가 1개 이상 포함됩니다. 이것이 수집될 ADC 채널 목록입니다. 행렬의 두 번째 행은 각 수집 채널의 차동 전압 기준을 나타냅니다. 기준은 `0`–`3` 범위의 코드를 사용하여 선택합니다.
  - 코드 `0`: 수집 중 차동 감산(differential subtraction)이 필요하지 않을 때 사용합니다. 모든 아날로그 입력이 접지(ground)를 기준으로 참조되며, 단일 종단(single-ended) 수집이라고도 합니다.
  - 코드 `1`: 수집 전에 인접 채널의 전압을 빼는 완전 차동(fully differential) 입력을 구현합니다(예: `code = 1`로 `ADC0`을 수집하면 `ADC0` 전압에서 `ADC1` 전압을 뺀 결과를 수집 버퍼에 기록합니다). 이 모드를 사용할 때는 일반적으로 짝수 채널에서만 데이터를 수집하므로 사용 가능한 채널 수가 사실상 절반으로 줄어듭니다.
  - 코드 `2`: `REF0` 아날로그 입력을 기준으로 하는 차동 입력을 구현합니다(핀 배열은 Datapixx 사용자 설명서를 참고하십시오). 이는 완전 차동 입력처럼 채널의 절반을 희생하지 않으면서도 고임피던스 차동 입력의 장점을 제공합니다.
  - 코드 `3`: `REF1` 아날로그 입력을 기준으로 하는 차동 입력을 구현합니다.
  단일 수집 스케줄 내에서 서로 다른 아날로그 채널에 서로 다른 코드를 사용할 수 있습니다. 예를 들어 `ADC0`과 `ADC1`은 단일 종단으로 수집하면서 `ADC2`는 `ADC3`을 기준으로, `ADC4`/`5`/`6`/`7`은 `REF0`을 기준으로 참조할 수 있습니다. 또한 `channelList`에 ADC 채널의 단일 행만 전달하는 것도 가능합니다. 이 경우 모든 ADC 채널이 단일 종단 방식으로 수집됩니다.
- `bufferBaseAddress`: Datapixx 내부에서 수집된 데이터를 보관할 RAM 버퍼의 시작 주소를 지정합니다. `StartAdcSchedule`을 호출한 후 이 주소에서 수집된 데이터를 업로드하려면 `ReadAdcBuffer`를 사용하십시오.
- `numBufferFrames`: Datapixx RAM 내 수집 버퍼의 원하는 크기를 지정합니다. 많은 응용 프로그램에서 Datapixx는 스트리밍 없이 전체 데이터셋을 수집할 수 있을 만큼 충분한 RAM을 보유하고 있습니다. 이러한 경우에는 `numBufferFrames`를 기본값인 `maxScheduleFrames`로 둘 수 있습니다. Datapixx는 일반적으로 모든 I/O 서브시스템(DAC/ADC/AUDIO 등)이 공유하는 128 MB의 내부 RAM을 가집니다. 시스템의 RAM 용량을 조회하려면 `Datapixx('GetRamSize')`를 사용할 수 있습니다. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면, 수집 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 수집 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아갑니다(wrap). 이러한 순환 버퍼(circular buffer) 효과를 사용하면 임의의 길이로 긴 아날로그 데이터셋을 수집할 수 있습니다. `GetAdcStatus`가 반환하는 `newBufferFrames`를 모니터링하면서 스트리밍 모드의 `ReadAdcBuffer`를 사용하여 새로 수집된 데이터를 Datapixx RAM에서 호스트로 업로드하면 됩니다.

모든 `StartAdcSchedule` 호출 앞에는 반드시 `SetAdcSchedule` 호출이 선행되어야 한다는 점에 유의하십시오(즉, `StartAdcSchedule`을 여러 번 호출할 때는 매번 별도의 `SetAdcSchedule` 호출이 필요합니다).

스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현된다는 점에 유의하십시오.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`StartAdcSchedule`, `StopAdcSchedule`, `GetAdcStatus`, `ReadAdcBuffer`
