# DatapixxAudioKey('Open') — 오디오 녹음 시스템 열기

음성 반응(Voice Key) 캡처용 Datapixx 오디오 입력 시스템을 샘플링 속도·채널·입력 단자·게인 설정과 함께 엽니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('Open', 48000, 0, 1, 1);   % 48kHz, 모노(좌우 평균), 마이크 입력
DatapixxAudioKey('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sampleRate` | 오디오 샘플링 속도(`8000`Hz~`96000`Hz 범위) | 기본 샘플링 속도 |
| `lrMode` | 입력 채널 모드(`0`=모노 좌우 평균, `1`=왼쪽만, `2`=오른쪽만, `3`=스테레오) | 기본 모드 |
| `inputJack` | 오디오 입력 단자(`1`=마이크, `2`=라인 입력) | `1`(마이크, 사전 선택 없을 때) |
| `inputGain` | 입력 앰프 게인 | 기본 게인 |

## 주의할 점

- 호출 시 이미 실행 중인 오디오 수집 작업이 있으면 즉시 중단됩니다.
- 사용을 마친 뒤에는 `DatapixxAudioKey('Close')`로 오디오 서브시스템을 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('Close')](DatapixxAudioKey-Close.md), [DatapixxAudioKey('CaptureNow')](DatapixxAudioKey-CaptureNow.md), [DatapixxAudioKey('TriggerLevel')](DatapixxAudioKey-TriggerLevel.md)</sub>
