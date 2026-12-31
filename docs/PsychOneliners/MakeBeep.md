# MakeBeep — 지정 주파수·길이의 순음(비프음) 파형 생성

> 📘 원문 번역본: [MakeBeep — 원문 충실 번역](../../docs-full-ko/PsychOneliners/MakeBeep.md)

지정한 주파수(`freq`, Hz)와 지속 시간(`duration`, 초)의 순음(pure tone) 비프음 파형 배열과 실제 사용된 샘플링 레이트를 반환합니다.

## 자주 쓰는 예시

```matlab
[beep, samplingRate] = MakeBeep(500, 0.2);
Snd('Open');
Snd('Play', beep);
beep48k = MakeBeep(500, 0.2, 48000);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `freq` | 생성할 순음의 주파수 (Hz) | 필수 |
| `duration` | 생성할 소리의 지속 시간 (초) | 필수 |
| `samplingRate` | 파형 생성에 사용할 샘플링 주파수 (Hz) | `Snd('DefaultRate')` |

## 주의할 점

- 밀리초 수준의 정밀한 청각 자극 타이밍이 필요한 실험에서는 `Snd` 대신 `PsychPortAudio`로 재생하는 것이 권장됩니다.
- `PsychPortAudio`와 함께 사용할 때는 오디오 장치의 실제 샘플링 레이트를 `samplingRate` 인자로 일치시켜 전달해야 음높이와 재생 길이가 정확합니다.

---
<sub>출처: [psychtoolbox.org/docs/MakeBeep](https://psychtoolbox.org/docs/MakeBeep) · 확인: 2026-12-26 · 관련: [Snd](../PsychBasic/Snd.md), [Beeper](../PsychBasic/Beeper.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
