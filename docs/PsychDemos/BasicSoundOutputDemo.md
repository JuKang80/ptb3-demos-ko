# BasicSoundOutputDemo — PsychPortAudio 소리 재생 기본 데모

> 📘 원문 번역본: [BasicSoundOutputDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicSoundOutputDemo.md)

`PsychPortAudio`로 오디오 파일을 불러와 재생하고 키 입력으로 정지하는 가장 기본적인 소리 출력 데모입니다.

## 자주 쓰는 예시

```matlab
BasicSoundOutputDemo;                            % 기본 내장 음원(handel.mat)을 무한 반복 재생
BasicSoundOutputDemo(1, 'stimulus.wav');         % 지정한 WAV 파일을 1회 재생
BasicSoundOutputDemo(2, 'stimulus.wav', 3);      % 3번 오디오 장치로 2회 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `repetitions` | 소리 반복 재생 횟수 (`0`이면 키 입력까지 무한 반복, `1`이면 1회 재생) | `0` |
| `wavfilename` | 재생할 `.wav` 파일 경로 (생략 시 MATLAB 내장 `handel.mat` 사용) | `[]` |
| `device` | 출력에 사용할 사운드카드 장치 인덱스 | `[]` (자동 선택) |

## 주의할 점

- 일반 소리 출력 흐름만 다루며 저지연 모드는 설정하지 않으므로, 1ms 미만 시작 정밀도나 10ms 미만 지연이 필요한 실험에서는 `help InitializePsychSound` 문서를 참고해 별도로 구성해야 합니다.
- 구형 `SND()`나 MATLAB 기본 `sound()`·`audioplayer()`보다 타이밍 정확도와 안정성이 높은 `PsychPortAudio` 사용을 권장합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundOutputDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicSoundOutputDemo](https://psychtoolbox.org/docs/BasicSoundOutputDemo) · 확인: 2026-12-26 · 관련: [BasicSoundInputDemo](BasicSoundInputDemo.md), [BasicSoundScheduleDemo](BasicSoundScheduleDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
