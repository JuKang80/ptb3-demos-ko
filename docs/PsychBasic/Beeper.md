# Beeper — 간단한 비프음 재생

> 📘 원문 번역본: [Beeper — 원문 충실 번역](../../docs-full-ko/PsychBasic/Beeper.md)

지정한 주파수·볼륨·지속 시간으로 간단한 비프음을 재생합니다. MATLAB 내장 `beep` 함수와의 이름 충돌을 피하기 위해 `Beeper`라는 이름을 사용합니다.

## 자주 쓰는 예시

```matlab
Beeper(400);                                    % 400 Hz, 볼륨 0.4, 0.15초 비프음 재생
Beeper('high', 0.3, 0.2);                       % 높은 음, 볼륨 0.3, 0.2초 비프음 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `frequency` | 재생할 주파수(Hz 숫자) 또는 프리셋 문자열(`'high'`, `'med'`, `'low'`) | `400` (Hz) |
| `fVolume` | `0`~`1` 범위로 정규화된 볼륨 | `0.4` |
| `durationSec` | 비프음 재생 지속 시간(초) | `0.15` |

## 주의할 점

- `fVolume`을 `1`로 지정하면 최대 볼륨으로 출력되어 매우 클 수 있으므로 낮은 값부터 테스트합니다.
- 내부적으로 `Snd()`를 호출합니다. `PsychPortAudio`와 동시에 사용하려면 `help Snd`를 확인해 `Snd('Open', pahandle, 1)` 방식으로 오디오 핸들을 공유해야 충돌을 막을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Beeper](https://psychtoolbox.org/docs/Beeper) · 확인: 2026-12-25 · 관련: [Snd](Snd.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [GiveFeedback](../Psychometric/GiveFeedback.md)</sub>
