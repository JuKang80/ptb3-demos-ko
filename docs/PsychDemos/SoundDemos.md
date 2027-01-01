# SoundDemos — 소리 데모 폴더

`PsychSound` 개요 문서에서 오디오 관련 데모 스크립트가 모여 있는 경로로 안내하는 `Psychtoolbox/PsychDemos/SoundDemos` 폴더입니다.

## 자주 쓰는 예시

```matlab
% 로컬 Psychtoolbox 설치 경로의 SoundDemos 폴더 확인
soundDemoDir = fullfile(PsychtoolboxRoot, 'PsychDemos', 'SoundDemos');
dir(soundDemoDir);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | 오디오 데모 스크립트를 모아 둔 폴더 이름으로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 공식 단독 문서 페이지는 제공되지 않으며(404), `PsychSound` 개요의 CONTENTS 안내를 기준으로 정리했습니다.
- 실제 오디오 출력·입력·스케줄링 구현은 `BasicSoundOutputDemo`, `BasicSoundInputDemo`, `SimpleSoundScheduleDemo` 등 개별 `PsychPortAudio` 데모 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (SoundDemos 단독 404·CONTENTS 언급 기준) · 확인: 2026-12-26 · 관련: [PsychSound](../PsychSound/PsychSound.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [BasicSoundInputDemo](BasicSoundInputDemo.md), [SimpleSoundScheduleDemo](SimpleSoundScheduleDemo.md)</sub>
