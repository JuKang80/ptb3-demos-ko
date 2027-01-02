# BasicSoundPhaseShiftDemo — 위상 이동 사인파 실시간 재생 데모

> 📘 원문 번역본: [BasicSoundPhaseShiftDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicSoundPhaseShiftDemo.md)

`PsychPortAudio`의 실시간 2채널 가중 믹싱으로 사인파와 90도 위상 이동 코사인파를 합성해, 위상을 동적으로 바꿀 때 불연속 잡음 없이 위상 이동 파형을 재생하는 데모입니다.

## 자주 쓰는 예시

```matlab
BasicSoundPhaseShiftDemo;       % 채널 1에 기준 신호, 채널 2에 위상 이동 신호 출력 및 화면 시각화
BasicSoundPhaseShiftDemo(1, 2); % 두 신호를 채널 2에 합쳐 보강·상쇄 간섭을 테스트하며 시각화
BasicSoundPhaseShiftDemo(0, 1); % 시각화 창 없이 출력만 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `showit` | 출력 신호 실시간 시각화 여부 (`1`: 채널 1 빨강·채널 2 초록으로 화면 표시, `0`: 표시 안 함) | `1` |
| `targetChannel` | 기준 사인파 출력 채널 (`1`: 채널 1로 분리 출력, `2`: 위상 이동 신호와 같은 채널 2로 합쳐 간섭 시뮬레이션) | `1` |

## 주의할 점

- 실제 청각 실험에서는 `targetChannel = 1`로 설정하고 외부 마이크와 오실로스코프 등으로 실제 사운드카드 출력 위상을 독립 검증해야 합니다.
- 실행 중 좌·우 화살표 키로 위상을 실시간 이동하고 `ESC` 키로 종료하며, 진폭 변조(AM)가 필요하면 `BasicAMAndMixScheduleDemo`를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundPhaseShiftDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicSoundPhaseShiftDemo](https://psychtoolbox.org/docs/BasicSoundPhaseShiftDemo) · 확인: 2026-12-26 · 관련: [BasicAMAndMixScheduleDemo](BasicAMAndMixScheduleDemo.md), [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio-Volume](../PsychSound/PsychPortAudio-Volume.md)</sub>
