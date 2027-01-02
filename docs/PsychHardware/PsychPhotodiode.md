# PsychPhotodiode — 포토다이오드로 시각 자극 시작 시점 측정

사운드카드 오디오 입력에 연결한 포토다이오드 신호를 `PsychPortAudio`로 녹음해 시각 자극의 실제 시작 시점(onset) 타임스탬프를 측정하는 드라이버입니다.

## 자주 쓰는 예시

```matlab
pdiode = PsychPhotodiode('Open');
PsychPhotodiode('CalibrateTriggerLevel', pdiode, window);
PsychPhotodiode('Start', pdiode, 3);
Screen('Flip', window);
onsetTimeSecs = PsychPhotodiode('WaitSignal', pdiode);
PsychPhotodiode('Close', pdiode);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 하위 명령(`'Open'`, `'Close'`, `'CalibrateTriggerLevel'`, `'TriggerLevel'`, `'Start'`, `'WaitSignal'`, `'Stop'`) | 필수 |
| `varargin` | 선택한 하위 명령에 필요한 핸들(`pdiode`), 창 핸들(`window`), 지속 시간, 임계 수준 등 추가 인자 | 명령별 기본값 |

## 주의할 점

- 사운드카드를 자동 타임스탬프가 달린 오실로그래프처럼 활용하므로, 포토다이오드가 사운드카드 오디오 입력에 올바르게 연결되어 있어야 합니다.
- `WaitSignal`은 반드시 `Start` 이후에 호출해야 하며, 실험 환경 밝기에 맞게 `CalibrateTriggerLevel`로 임계값을 먼저 보정하는 것이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-23 · 관련: [PsychPhotodiode('Open')](PsychPhotodiode-Open.md), [PsychPhotodiode('CalibrateTriggerLevel')](PsychPhotodiode-CalibrateTriggerLevel.md), [PsychPhotodiode('Start')](PsychPhotodiode-Start.md), [PsychPhotodiode('WaitSignal')](PsychPhotodiode-WaitSignal.md), [PsychPhotodiode('TriggerLevel')](PsychPhotodiode-TriggerLevel.md), [PsychPhotodiode('Stop')](PsychPhotodiode-Stop.md), [PsychPhotodiode('Close')](PsychPhotodiode-Close.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
