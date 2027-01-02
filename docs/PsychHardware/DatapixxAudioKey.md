# DatapixxAudioKey — DataPixx 오디오 키/보이스 키 드라이버

> 📘 원문 번역본: [DatapixxAudioKey — 원문 충실 번역](../../docs-full-ko/PsychHardware/DatapixxAudioKey.md)

Datapixx에서 오디오를 녹음하면서 시각 자극 Flip과 동기화하고, 음성 반응 시작 시점을 정밀하게 타임스탬프로 기록하는 프로토타입 보이스 키(Voice Key) 함수입니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('Open', 48000, 0, 1);                      % 오디오 입력 열기
DatapixxAudioKey('TriggerLevel', 0.1);                      % 반응 감지 임계값 설정
DatapixxAudioKey('CaptureAtFlip', [], 5);                   % 다음 Flip에 맞춰 캡처 예약
Screen('Flip', window);
[audioData, reactionTime] = DatapixxAudioKey('GetResponse', 2, 1, 1);
DatapixxAudioKey('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 하위 명령(`'Open'`, `'Close'`, `'CaptureNow'`, `'CaptureAtFlip'`, `'GetResponse'`, `'TriggerLevel'`, `'AutoTriggerLevel'`, `'StopCapture'`) | 필수 |
| `varargin` | 각 하위 명령에 필요한 추가 인자(`sampleRate`, `maxDurationSecs`, `flipCount`, `newLevel` 등) | 명령별 기본값 |

## 주의할 점

- 실험적 개념 검증(prototype) 구현이므로 향후 버전에서 함수 이름·동작·인터페이스가 예고 없이 변경될 수 있습니다.
- `CaptureAtFlip`은 미래의 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 시점에 시작되므로 시작 타임스탬프를 반환하지 않으며, 해당 Flip 호출 이후에 `GetResponse`를 실행해야 합니다.
- `AutoTriggerLevel`은 캡처 시작 직후 침묵 구간(`silenceSecs`)의 최대 잡음 샘플보다 10% 높은 값을 트리거 임계값으로 자동 설정합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-23 · 관련: [DatapixxAudioKey('Open')](DatapixxAudioKey-Open.md), [DatapixxAudioKey('CaptureNow')](DatapixxAudioKey-CaptureNow.md), [DatapixxAudioKey('CaptureAtFlip')](DatapixxAudioKey-CaptureAtFlip.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md), [DatapixxAudioKey('TriggerLevel')](DatapixxAudioKey-TriggerLevel.md), [DatapixxAudioKey('AutoTriggerLevel')](DatapixxAudioKey-AutoTriggerLevel.md), [DatapixxAudioKey('StopCapture')](DatapixxAudioKey-StopCapture.md), [DatapixxAudioKey('Close')](DatapixxAudioKey-Close.md)</sub>
