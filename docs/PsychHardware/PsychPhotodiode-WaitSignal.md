# PsychPhotodiode('WaitSignal') — 자극 시작 시점 신호 기다리기

진행 중인 포토다이오드 캡처에서 신호 강도가 트리거 임계 수준을 처음 넘는 시점의 `GetSecs` 타임스탬프와 오디오 데이터를 반환합니다.

## 자주 쓰는 예시

```matlab
[onsetTimeSecs, audiodata, rawaudiodata] = PsychPhotodiode('WaitSignal', pdiode);
onsetTimeSecs = PsychPhotodiode('WaitSignal', pdiode, 2.0, 0);   % 비차단 폴링
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 연 포토다이오드 핸들 | 필수 |
| `maxWaitTime` | 신호를 기다릴 최대 시간(초) | `Start`에 지정한 `maxDurationSecs` |
| `blocking` | `1`=신호 검출 또는 타임아웃까지 대기, `0`=미검출 시 빈 `[]` 즉시 반환(폴링용) | `1` |
| `onsetTimeSecs` *(반환)* | 마지막 `Start` 이후 트리거 임계 수준을 처음 넘은 시스템(`GetSecs`) 시각(초; 미검출 시 `[]`) | — |
| `audiodata` *(반환)* | 타임스탬프 계산에 사용한 전처리된 오디오 행 벡터 | — |
| `rawaudiodata` *(반환)* | 원본 캡처 오디오 데이터(모노 1행·스테레오 2행, 샘플 범위 `[-1, 1]`) | — |

## 주의할 점

- `PsychPhotodiode('Start')`로 캡처를 시작하지 않은 상태에서 호출하면 오류가 발생합니다.
- `WaitSignal`이 반환되면 캡처와 신호 대기가 자동 종료되며, 예외는 `blocking = 0`으로 폴링했을 때 아직 신호가 잡히지 않아 빈 `[]`를 반환한 경우뿐입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('Start')](PsychPhotodiode-Start.md), [PsychPhotodiode('TriggerLevel')](PsychPhotodiode-TriggerLevel.md), [PsychPhotodiode('CalibrateTriggerLevel')](PsychPhotodiode-CalibrateTriggerLevel.md), [PsychPhotodiode('Stop')](PsychPhotodiode-Stop.md)</sub>
