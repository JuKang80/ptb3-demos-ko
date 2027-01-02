# PsychPortAudio — 고음질·고정밀 사운드 드라이버

> 📘 원문 번역본: [PsychPortAudio — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio.md)

PortAudio 라이브러리 기반의 Psychtoolbox-3 표준 사운드 드라이버로, 기존 `SND()`와 다른 사운드 드라이버를 대체합니다. 저지연 재생·예약 시작·비동기 배경 재생·다채널 캡처·스케줄 믹싱을 지원합니다.

## 자주 쓰는 예시

```matlab
InitializePsychSound(1);                               % 사운드 드라이버 초기화 (필수)
pahandle = PsychPortAudio('Open', [], 1, 1, 48000, 2); % 기본 재생 장치 열기
PsychPortAudio('FillBuffer', pahandle, audioData);     % 재생 버퍼 채우기
PsychPortAudio('Start', pahandle, 1, 0, 1);            % 재생 시작 및 시작 시각 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 실행할 하위 명령 문자열 (예: `'Open'`, `'FillBuffer'`, `'Start'`, `'Stop'`, `'GetStatus'`, `'Close'`) | 하위 명령 요약 출력 |
| `...` | 선택한 하위 명령에 필요한 장치 핸들(`pahandle`)과 세부 인자 | 하위 명령별 기본값 |

주요 하위 명령 분류는 다음과 같습니다:
- 일반 정보·설정: `Version`, `Verbosity`, `GetOpenDeviceCount`, `GetDevices`, `EngineTunables`, `RunMode`
- 장치·볼륨·지연: `Open`, `OpenSlave`, `Close`, `SetOpMode`, `LatencyBias`, `Volume`
- 버퍼·스케줄: `FillBuffer`, `CreateBuffer`, `DeleteBuffer`, `RefillBuffer`, `SetLoop`, `UseSchedule`, `AddToSchedule`
- 재생·캡처: `Start`, `RescheduleStart`, `GetStatus`, `GetAudioData`, `Stop`

## 주의할 점

- `PsychPortAudio()`를 처음 호출하기 전에 반드시 `InitializePsychSound`를 먼저 호출해야 합니다. 빠뜨리면 `"Invalid MEX file"` 오류로 초기화가 실패할 수 있습니다.
- 시각 자극과 소리 시작을 밀리초 이하 정밀도로 동기화하거나 다채널·전이중·다중 사운드카드 병렬 재생을 사용할 때는 `BasicSoundOutputDemo`, `BasicSoundInputDemo` 데모와 `InitializePsychSound` 설정을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio](https://psychtoolbox.org/docs/PsychPortAudio) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [GetStatus](PsychPortAudio-GetStatus.md), [BasicSoundOutputDemo](../PsychDemos/BasicSoundOutputDemo.md), [BasicSoundInputDemo](../PsychDemos/BasicSoundInputDemo.md)</sub>
