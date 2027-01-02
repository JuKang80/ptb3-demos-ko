# DatapixxAudioKey('CaptureAtFlip') — Flip 시점에 맞춰 오디오 캡처 예약

앞으로 실행될 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`의 시각 자극 제시 시점에 동기화해 오디오 캡처를 예약합니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('CaptureAtFlip', [], 5);      % 다음 Flip에 맞춰 최대 5초 캡처 예약
Screen('Flip', window);                        % 자극 제시와 동시에 오디오 캡처 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `flipCount` | 캡처를 시작할 대상 Flip 번호(`0` 또는 `[]`이면 다음 Flip, 현재 번호는 `PsychDataPixx('FlipCount')`로 조회) | 다음 Flip |
| `maxDurationSecs` | 자동 종료까지의 최대 캡처 시간 상한(초) | `30` |
| `startOffsetSecs` | Flip 시점 대비 캡처 시작 지연 오프셋(초) | `0` |
| `bufferBaseAddress` | 오디오 캡처 버퍼 시작 메모리 주소 | `20e6` |
| `numBufferFrames` | 캡처 버퍼 크기(프레임 수) | `maxScheduleFrames` |

## 주의할 점

- 미래의 Flip 시점에 실행되므로 이 함수는 캡처 시작 타임스탬프를 반환하지 않습니다.
- `flipCount`를 제외하면 나머지 인자 동작은 `DatapixxAudioKey('CaptureNow')`와 동일하며, 버퍼 주소·크기는 특별한 이유가 없으면 기본값을 유지합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('CaptureNow')](DatapixxAudioKey-CaptureNow.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md), [PsychDataPixx('FlipCount')](PsychDataPixx-FlipCount.md)</sub>
