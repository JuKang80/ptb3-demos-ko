# DatapixxAudioKey('GetResponse') — 캡처된 오디오 데이터와 시작 시각 조회

실행 중인 오디오 캡처에서 녹음된 파형 데이터와 트리거 수준을 처음 넘은 반응 시작 시각을 가져옵니다.

## 자주 쓰는 예시

```matlab
[audioData, reactionTime] = DatapixxAudioKey('GetResponse', 2, 1, 1);   % 2초 분량 대기 후 캡처 중지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `amountSecs` | 반환받을 오디오 데이터 길이(초) | 호출 시점 가용 전체 |
| `blocking` | 요청 분량이 부족할 때 동작(`1`=충족될 때까지 대기, `0`=빈 `[]` 즉시 반환) | `1` |
| `stopCapture` | 데이터 반환과 동시에 캡처를 멈출지 여부(`1`=중지, `0`=계속 캡처) | `0` |
| `audiodata` *(반환)* | `[-1, 1]` 범위 오디오 파형(모노 1행, 스테레오 2행) | — |
| `onsetTimeSecs` *(반환)* | 캡처 시작 후 `TriggerLevel`을 처음 초과한 시점(초, 음성 반응 시작 시각) | — |

## 주의할 점

- `CaptureNow`로 캡처를 시작했거나 `CaptureAtFlip`으로 예약한 대상 `Screen('Flip')` 호출이 실행된 뒤에만 호출해야 하며, 그 이전에 호출하면 오류가 발생합니다.
- 비차단(`blocking=0`) 폴링으로 데이터를 나눠 읽을 때는 빈 배열 `[]` 반환 여부를 확인하며 재시도합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('CaptureNow')](DatapixxAudioKey-CaptureNow.md), [DatapixxAudioKey('CaptureAtFlip')](DatapixxAudioKey-CaptureAtFlip.md), [DatapixxAudioKey('TriggerLevel')](DatapixxAudioKey-TriggerLevel.md)</sub>
