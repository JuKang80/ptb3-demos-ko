# PsychPortAudio('GetStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('GetStatus') — 오디오 장치 상태·타이밍 조회](../../docs/PsychSound/PsychPortAudio-GetStatus.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
status = PsychPortAudio('GetStatus', pahandle);
```

장치 `'pahandle'`의 현재 상태에 관한 상태 정보를 담은 구조체 `'status'`를 반환합니다.

이 구조체에는 다음 필드가 포함됩니다:

- `Active`: 재생 또는 녹음이 활성 상태이면 `1`, 재생/녹음이 정지되었거나 아직 시작되지 않았으면 `0`입니다.
- `RequestedStartTime`: 재생/녹음 시작 이후 오디오 스트림의 요청된 시작 시각입니다.
- `StartTime`: 재생/녹음 시작 이후 오디오 스트림의 실제 시작 시각입니다. 재생과 녹음이 모두 활성화된 경우(전이중, full-duplex 모드)에는 사운드 재생의 시작 시각, 즉 첫 번째 샘플이 스피커에 도달한 시점의 추정치입니다. 순수 재생 모드에서도 동일합니다.
- `CaptureStartTime`: 오디오 캡처가 활성화된 경우 캡처의 시작 시각으로, 첫 번째 사운드 샘플이 캡처된 시점의 추정치입니다. 순수 캡처 모드에서는 `StartTime`과 거의 동일하지만, 재생이 활성화된 경우에는 `StartTime`과 `CaptureStartTime`이 달라집니다. `CaptureStartTime`은 사용자가 제공한 `'LatencyBias'`를 반영하지 않습니다.
- `RequestedStopTime`: `'Start'`, `'RescheduleStart'` 또는 `'Stop'` 함수의 `'stopTime'` 매개변수를 통해 선택한 사운드 재생의 요청된 정지/종료(offset) 시각입니다. 정지 시각이 지정되지 않았다면 매우 큰(사실상 무한대에 가까운) 값이 표시됩니다.
- `EstimatedStopTime`: 사운드 재생이 멈춘 추정 시각입니다. 마지막 오디오 샘플이 정확히 언제 스피커에서 빠져나갈지에 대한 추정치입니다. 추정치를 아직 사용할 수 없는 동안에는 `0`입니다. 사운드 재생에 수반되는 지연 시간(latency) 때문에 이 값은 실제 사운드 종료 시점보다 몇 밀리초 전이나 후에 사용할 수 있게 될 수 있습니다.
- `CurrentStreamTime`: 가장 최근에 제출(submit)된 샘플이 스피커에 도달할 시점의 추정치입니다. 아래의 `'PositionSecs'`에 대략 대응하지만 절대 실시간(absolute realtime) 기준입니다.
- `ElapsedOutSamples`: 재생 시작 이후 출력된 총 샘플 수입니다. 이 카운트는 재생 시작부터 재생 정지까지 단조 증가합니다. 이 값은 시각 `'CurrentStreamTime'`에 스피커에 도달할 절대 샘플 위치를 나타냅니다.
- `PositionSecs`: 현재 버퍼의 현재 재생 루프 내에서 현재 스트림 재생 위치를 초 단위로 추정한 값입니다. 사운드 시스템에 제출된 사운드의 양을 측정할 뿐 스피커에서 실제로 나간 사운드의 양(즉, 드라이버 및 하드웨어 지연 시간)을 고려하지 않으므로 완전히 정확하지는 않습니다.
- `SchedulePosition`: 실행 중인 스케줄이 있는 경우 해당 스케줄에서의 현재 위치입니다.
- `XRuns`: 버퍼 오버런(overrun) 또는 언더런(underrun) 조건으로 인한 드롭아웃(dropout) 횟수입니다. 알고리즘이 일부 드롭아웃을 놓칠 수 있으므로 완벽하게 신뢰할 수는 없습니다. 다시 말해 `0`이 아니거나 증가하는 값은 재생 또는 캡처 중 오디오 글리치(glitch)가 발생했음을 의미하지만, `0`이거나 변하지 않는 값이라고 해서 글리치가 전혀 없었다는 뜻은 아닙니다. 일부 운영체제나 오디오 하드웨어에서는 일부 글리치를 신뢰성 있게 감지할 수 없기 때문입니다.
- `TotalCalls`, `TimeFailed`, `BufferSize`: PsychPortAudio 자체의 디버깅 용도로만 사용됩니다.
- `CPULoad`: 재생 엔진이 CPU에 가하는 부하의 크기입니다. 값은 `0.0`(`0%`)부터 `1.0`(`100%`)까지입니다. `1.0`에 가까운 값은 시스템이 부하를 감당하지 못하고 있으며 타이밍 글리치나 사운드 글리치가 발생할 가능성이 높음을 나타냅니다. 이 경우 시스템의 부하를 줄여 보십시오.
- `PredictedLatency`: 드라이버와 하드웨어 조합의 지연 시간(초)입니다. `PsychPortAudio('Start' ...)`를 통해 요청한 시작(onset) 시각에 맞춰 실제 재생이 제때 시작되도록 하려면 사운드 장치를 얼마나 미리 시작해야 하는지를 알려 줍니다. Linux나 MacOS/X 같은 고품질 시스템에서는 표준 하드웨어에서도 `5` msec 이하의 낮은 값을 허용할 수 있습니다. 다른 운영체제에서는 수십~수백 밀리초의 여유 시간(headstart)이 필요할 수 있습니다. 주의: 전이중(full-duplex) 모드에서 이 값은 사운드 입력이 아니라 사운드 출력의 지연 시간만을 가리킵니다! 또한 이 값은 추정치일 뿐 100% 신뢰할 수는 없습니다.
- `LatencyBias`: 드라이버의 추정치가 약간 어긋나는 경우 `PsychPortAudio('LatencyBias', pahandle, bias);`를 통해 추가로 적용할 수 있는 바이어스(bias) 설정으로, 미세 조정을 가능하게 합니다.
- `SampleRate`: 재생/녹음의 샘플링 레이트로 초당 샘플 수(Hz)입니다.
- `OutDeviceIndex`: 재생 장치의 장치 인덱스이며, 재생용으로 열리지 않은 경우 `-1`입니다. `PsychPortAudio('GetDevices', [], OutDeviceIndex);`에 `OutDeviceIndex`를 전달하여 해당 장치의 정보를 조회할 수 있습니다.
- `InDeviceIndex`: 캡처 장치의 장치 인덱스이며, 캡처용으로 열리지 않은 경우 `-1`입니다.
- `RecordedSecs`: 캡처 시작 이후 녹음된 사운드 데이터의 총량(초)입니다.
- `ReadSecs`: 내부 버퍼에서 가져온(fetched) 사운드 데이터의 총량(초)입니다. `RecordedSecs`와 `ReadSecs`의 차이가 아직 가져가지 않고 대기 중인 녹음 사운드 데이터의 양입니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
