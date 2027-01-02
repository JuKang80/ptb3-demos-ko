# BasicSoundScheduleDemo — 오디오 스케줄·사전 버퍼 기본 데모

> 📘 원문 번역본: [BasicSoundScheduleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicSoundScheduleDemo.md)

`PsychPortAudio`에서 여러 오디오 버퍼를 미리 메모리에 올려 두고, 재생목록 형태의 오디오 스케줄로 소리 시퀀스를 예약하거나 재생 중 동적으로 추가하는 방법을 보여 주는 데모입니다.

## 자주 쓰는 예시

```matlab
BasicSoundScheduleDemo;                                     % Psychtoolbox 기본 음원들로 스케줄 데모 실행
soundFiles = {'tone1.wav', 'tone2.wav', 'tone3.wav'};
BasicSoundScheduleDemo(soundFiles);                         % 여러 WAV 파일을 스케줄에 등록해 실행
BasicSoundScheduleDemo('tone1.wav', 2);                     % 2번 오디오 장치로 지정 파일 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `wavfilenames` | 불러올 `.wav` 파일 이름 문자열 또는 여러 파일 경로의 셀 배열 | `[]` (PTB 기본 음원 사용) |
| `device` | 출력에 사용할 사운드카드 장치 인덱스 | `[]` (자동 선택) |

## 주의할 점

- 실험 시작 전에 오디오 버퍼를 미리 생성해 두면 시각 자극의 `Texture`나 오프스크린 창처럼 빠른 재생과 적은 메모리 사용에 유리하며, 데모는 가능하면 모든 음원을 같은 샘플링 레이트로 리샘플링합니다.
- 각 음원의 첫 1초를 재생한 뒤 대화식 모드로 전환되며 `F1`~`F10` 또는 문자 키로 재생 음원을 고르고 다른 키를 눌러 루프를 종료합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundScheduleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicSoundScheduleDemo](https://psychtoolbox.org/docs/BasicSoundScheduleDemo) · 확인: 2026-12-26 · 관련: [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio-CreateBuffer](../PsychSound/PsychPortAudio-CreateBuffer.md), [PsychPortAudio-UseSchedule](../PsychSound/PsychPortAudio-UseSchedule.md), [PsychPortAudio-AddToSchedule](../PsychSound/PsychPortAudio-AddToSchedule.md)</sub>
