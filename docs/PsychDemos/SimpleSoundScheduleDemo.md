# SimpleSoundScheduleDemo — 소리 스케줄 간단 데모

> 📘 원문 번역본: [SimpleSoundScheduleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleSoundScheduleDemo.md)

`PsychPortAudio` 소리 스케줄 기능으로 트리거 이벤트 이후 정해진 시각(예: 5초, 10초, 15초 뒤)에 1초짜리 삐 소리 시퀀스를 재생하는 기본 데모입니다.

## 자주 쓰는 예시

```matlab
SimpleSoundScheduleDemo;  % 키 입력 트리거 기준 3시행 소리 스케줄 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 3시행 스케줄 데모 실행 | — |

## 주의할 점

- 총 3시행을 수행하며 각 시행마다 키 입력을 기다린 뒤 삐 소리 3개 스케줄을 실행하고 종료합니다.
- 데모에서는 키 입력을 트리거로 사용하지만, 실제 실험에서는 시각 자극 시작 시점이나 외부 트리거 신호로 바꿀 수 있습니다.
- 더 복잡한 스케줄 제어는 `BasicSoundScheduleDemo`를, 오디오 믹싱까지 포함한 예제는 `BasicAMAndMixScheduleDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/SimpleSoundScheduleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleSoundScheduleDemo](https://psychtoolbox.org/docs/SimpleSoundScheduleDemo) · 확인: 2026-12-26 · 관련: [BasicSoundScheduleDemo](BasicSoundScheduleDemo.md), [BasicAMAndMixScheduleDemo](BasicAMAndMixScheduleDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
