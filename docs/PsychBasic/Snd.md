# Snd — 간단한 소리 재생 (구 사운드 드라이버, 비권장)

> 📘 원문 번역본: [Snd — 원문 충실 번역](../../docs-full-ko/PsychBasic/Snd.md)

간단한 청각 피드백 톤을 재생하는 Psychtoolbox 구 사운드 드라이버입니다. 정밀한 오디오 자극 제시에는 더 이상 권장되지 않으므로 대신 `PsychPortAudio`를 사용합니다.

## 자주 쓰는 예시

```matlab
sampleRate = 44100;
soundSignal = sin(2 * pi * 440 * (0:sampleRate/2) / sampleRate);
Snd('Play', soundSignal, sampleRate);           % 0.5초 440 Hz 모노 톤 재생
Snd('Wait');                                    % 재생 완료까지 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 실행할 하위 명령 (`'Play'`, `'Open'`, `'Close'`, `'Wait'`, `'IsPlaying'`, `'Quiet'`, `'DefaultRate'`, `'Verbosity'`, `'Oldstyle'`) | 필수 |
| `signal` | 재생할 오디오 샘플 배열 (`-1`~`1` 권장; 1행은 모노, 2행은 스테레오) | `'Play'` 외 생략 |
| `rate` | 샘플레이트(Hz, 명시적 지정 또는 `Snd('DefaultRate')` 조회 권장) | `44100` Hz (`DefaultRate`) |
| `sampleSize` | 하위 호환용 비트 깊이 (`8` 또는 `16`, `audioplayer()` 백엔드에서만 전달) | 선택 |

성공 시 반환값 `err`은 `0`, 실패 시 `0`이 아닌 오류 번호를 돌려줍니다.

## 주의할 점

- **사용 중단(DEPRECATED) 및 타이밍 한계**: 기본 `audioplayer()` 백엔드는 지연이 크고 타임스탬프 정밀도가 낮으며, `PsychPortAudio` 래퍼 모드 역시 저정밀도입니다. 단순 피드백 톤이나 `Beeper`·Eyelink 캘리브레이션 외의 실험 자극은 `PsychPortAudio`로 직접 재생합니다.
- **`PsychPortAudio`와 장치 공유**: `PsychPortAudio`와 `Snd`/`Beeper`/Eyelink 피드백을 함께 쓸 때는 `Snd('Open', audioHandle, 1)`로 핸들을 공유하고 종료 시 `Snd('Close', 1)`로 분리합니다. 세 번째 인자 `1`을 생략하면 `Beeper()`가 1회 재생 뒤 `Snd('Close')`를 호출해 공유가 끊깁니다.
- 백엔드를 강제하려면 `PsychtoolboxConfigDir()` 폴더에 빈 파일 `Snd_use_oldstyle.txt`(`audioplayer()` 강제) 또는 `Snd_use_newstyle.txt`(`PsychPortAudio` 강제)를 두거나 `Snd('Oldstyle')`을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Snd](https://psychtoolbox.org/docs/Snd) · 확인: 2026-12-25 · 관련: [PsychPortAudio](../PsychSound/PsychPortAudio.md), [Beeper](Beeper.md), [MakeBeep](../PsychOneliners/MakeBeep.md)</sub>
