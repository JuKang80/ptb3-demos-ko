# PsychPortAudio('GetStatus') — 오디오 장치 상태·타이밍 조회

> 📘 원문 번역본: [PsychPortAudio('GetStatus') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-GetStatus.md)

오디오 장치 `pahandle`의 재생·녹음 활성 여부, 실제 시작·종료 시각 추정치, 지연 시간, CPU 부하, 드롭아웃 횟수 등을 담은 구조체 `status`를 반환합니다.

## 자주 쓰는 예시

```matlab
audioStatus = PsychPortAudio('GetStatus', pahandle);
isPlaying = audioStatus.Active;               % 1: 재생·녹음 중, 0: 정지
startSec = audioStatus.StartTime;             % 첫 샘플이 스피커에 닿은 시각 추정치(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 상태를 조회할 오디오 장치 핸들 | 필수 |

반환 구조체 `status`의 주요 필드는 다음과 같습니다: 활성·진행(`Active`, `CurrentStreamTime`, `ElapsedOutSamples`, `PositionSecs`, `SchedulePosition`), 타이밍(`RequestedStartTime`, `StartTime`, `CaptureStartTime`, `RequestedStopTime`, `EstimatedStopTime`), 지연·부하(`PredictedLatency`, `LatencyBias`, `CPULoad`, `XRuns`), 장치·캡처(`SampleRate`, `OutDeviceIndex`, `InDeviceIndex`, `RecordedSecs`, `ReadSecs`; `RecordedSecs - ReadSecs`가 미수신 녹음량), 내부 디버깅(`TotalCalls`, `TimeFailed`, `BufferSize`).

## 주의할 점

- `XRuns`가 `0`이거나 변하지 않더라도 일부 드롭아웃을 감지하지 못할 수 있으므로 글리치가 전혀 없었다는 보장은 아닙니다. 반대로 `XRuns > 0`이거나 증가하면 글리치가 발생한 것입니다.
- `CPULoad`(`0.0`~`1.0`)가 `1.0`에 가까우면 타이밍·사운드 글리치가 생기기 쉬우므로 시스템 부하를 줄여야 합니다.
- `PredictedLatency`(추정치, 전이중에서는 출력 지연만 표시), `PositionSecs`(하드웨어 지연 미반영), `CaptureStartTime`(`LatencyBias` 미반영)은 추정·제한 특성이 있으므로 정밀 실험에서는 실측 보정이 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-GetStatus](https://psychtoolbox.org/docs/PsychPortAudio-GetStatus) · 확인: 2026-12-22 · 관련: [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [LatencyBias](PsychPortAudio-LatencyBias.md), [GetDevices](PsychPortAudio-GetDevices.md)</sub>
