# PsychPortAudio('GetStatus') — 장치 상태 조회하기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetStatus
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
status = PsychPortAudio('GetStatus', pahandle);
```

장치 `pahandle`의 현재 상태를 담은 구조체 `status`를 돌려줘요. 주요 필드는 아래와 같아요.

- `Active`: 재생·녹음 중이면 1, 멈췄거나 아직 시작 전이면 0이에요.
- `RequestedStartTime`: 요청한 오디오 스트림 시작 시각이에요.
- `StartTime`: 실제 시작 시각이에요. 전이중(full-duplex)이나 순수 재생에서는 첫 샘플이 스피커에 닿은 시점의 추정값이에요.
- `CaptureStartTime`: 캡처 시작 시각으로, 첫 소리 샘플이 캡처된 시점의 추정값이에요. 순수 캡처에서는 `StartTime`과 거의 같지만 재생이 함께 있으면 달라져요. 사용자가 준 `LatencyBias`는 반영하지 않아요.
- `RequestedStopTime`: 'Start'·'RescheduleStart'·'Stop'의 `stopTime`으로 정한 요청 멈춤·소리 종료 시각이에요. 정하지 않았으면 매우 큰(사실상 무한한) 값이 나와요.
- `EstimatedStopTime`: 마지막 오디오 샘플이 스피커를 떠나는 시점의 추정값이에요. 추정치를 얻을 수 없으면 0이고, 재생 지연 때문에 실제 소리 종료 몇 밀리초 전후에 값이 나타날 수 있어요.
- `CurrentStreamTime`: 가장 최근에 제출한 샘플이 스피커에 닿을 시점의 추정값으로, 아래 `PositionSecs`에 대응하는 절대 실시간이에요.
- `ElapsedOutSamples`: 재생 시작 이후 재생된 총 샘플 수예요. 시작부터 멈춤까지 단조롭게 늘고, `CurrentStreamTime`에 스피커에 닿을 절대 샘플 위치를 뜻해요.
- `PositionSecs`: 현재 버퍼의 현재 재생 루프 안에서 스트림 재생 위치(초)의 추정값이에요. 소리 시스템에 제출된 양을 재는 것이라 스피커를 떠난 양이 아니고, 드라이버·하드웨어 지연을 반영하지 않아 완전히 정확하지는 않아요.
- `SchedulePosition`: 실행 중인 스케줄이 있으면 그 안에서의 현재 위치예요.
- `XRuns`: 버퍼 오버런·언더런으로 인한 드롭아웃 횟수예요. 알고리즘이 일부를 놓칠 수 있어 완전히 믿을 수는 없어요. 0이 아니거나 늘어나는 값은 글리치가 있었다는 뜻이지만, 0이거나 일정하다고 글리치가 없었다는 뜻은 아니에요.
- `TotalCalls`, `TimeFailed`, `BufferSize`: PsychPortAudio 자체 디버깅용이에요.
- `CPULoad`: 재생 엔진이 CPU에 주는 부하로 0.0(0%)부터 1.0(100%)까지예요. 1.0에 가까우면 시스템이 부하를 감당 못 해 타이밍·소리 글리치가 생기기 쉬우니 부하를 줄이세요.
- `PredictedLatency`: 드라이버+하드웨어 조합의 지연(초)이에요. 원하는 자극 시작 시점에 실제로 재생이 시작되려면 'Start'로 얼마나 일찍 시작해야 하는지 알려줘요. Linux나 macOS 같은 고품질 시스템은 표준 하드웨어에서 5밀리초 이하도 가능하고, 다른 운영체제는 수십~수백 밀리초의 선행 시간이 필요할 수 있어요. 전이중 모드에서는 소리 출력 지연만 뜻하고 입력 지연은 아니에요. 추정치라 100% 믿을 수는 없어요.
- `LatencyBias`: `PsychPortAudio('LatencyBias', pahandle, bias)`로 추가로 거는 바이어스 설정이에요. 드라이버 추정치가 조금 어긋날 때 미세 조정에 써요.
- `SampleRate`: 재생·녹음 샘플링 레이트(Hz)예요.
- `OutDeviceIndex`: 재생 장치의 장치 인덱스이고, 재생용으로 열지 않았으면 -1이에요. `PsychPortAudio('GetDevices', [], OutDeviceIndex)`에 넘겨 장치 정보를 조회할 수 있어요.
- `InDeviceIndex`: 캡처 장치의 장치 인덱스이고, 캡처용으로 열지 않았으면 -1이에요.
- `RecordedSecs`: 캡처 시작 이후 녹음된 소리 데이터 총량(초)이에요.
- `ReadSecs`: 내부 버퍼에서 가져간 소리 데이터 총량(초)이에요. `RecordedSecs`에서 빼면 아직 가져가지 않은 녹음 데이터 양이 돼요.

[역주] 원문에 "stopTime paramter", "has been sprecified"라는 오타가 있어요. 각각 parameter, specified로 읽어 번역했어요.
