# DatapixxAudioKey('CaptureNow') — 오디오 캡처 즉시 시작

최소 지연으로 오디오 캡처를 즉시 시작하고 캡처 시작 시점의 타임스탬프를 반환합니다.

## 자주 쓰는 예시

```matlab
[startTimeBox, startTimeGetSecs] = DatapixxAudioKey('CaptureNow', 5);   % 최대 5초 즉시 캡처
[audioData, reactionTime] = DatapixxAudioKey('GetResponse', 2, 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `maxDurationSecs` | 자동 종료까지의 최대 캡처 시간 상한(초) | `30` |
| `startOffsetSecs` | 캡처 시작을 지연할 오프셋 시간(초) | `0` |
| `bufferBaseAddress` | 오디오 캡처 버퍼 시작 메모리 주소 | `20e6` |
| `numBufferFrames` | 캡처 버퍼 크기(프레임 수) | `maxScheduleFrames` |
| `startTimeBox` *(반환)* | `startOffsetSecs`를 반영한 Datapixx 내부 시계 기준 캡처 시작 시각 | — |
| `startTimeGetSecs` *(반환)* | Psychtoolbox `GetSecs` 시계로 변환한 캡처 시작 시각 | — |

## 주의할 점

- 안정성과 메모리 효율을 위해 `maxDurationSecs`는 실험에 맞는 합리적인 상한을 지정하고, 버퍼 주소·크기는 가급적 기본값을 유지합니다.
- `startTimeBox`를 더 정밀하게 호스트 시계로 매핑하려면 `PsychDataPixx`의 시간 변환 함수를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('CaptureAtFlip')](DatapixxAudioKey-CaptureAtFlip.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md), [PsychDataPixx('BoxsecsToGetsecs')](PsychDataPixx-BoxsecsToGetsecs.md)</sub>
