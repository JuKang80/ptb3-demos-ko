# BasicAMAndMixScheduleDemo — 소리 스케줄·볼륨·AM·믹싱 데모

> 📘 원문 번역본: [BasicAMAndMixScheduleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicAMAndMixScheduleDemo.md)

`PsychPortAudio` 마스터-슬레이브 오디오 장치로 다중 보이스 믹싱, 볼륨 조절, 진폭 변조(AM), 정밀 타이밍 소리 스케줄을 함께 시연하는 기본 데모입니다.

## 자주 쓰는 예시

```matlab
BasicAMAndMixScheduleDemo;    % 기본 오디오 출력 장치로 실행
BasicAMAndMixScheduleDemo(3); % 장치 인덱스 3번 사운드카드를 지정해 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `device` | 마스터 재생 장치로 열 오디오 장치 인덱스 (`[]`이면 기본 장치 자동 선택) | `[]` |

## 주의할 점

- 슬레이브 장치별 볼륨과 마스터 볼륨을 독립적으로 제어하고, 각 슬레이브 장치에 동기화된 AM 진폭 변조와 반복 소리 스케줄을 적용하는 패턴을 보여 줍니다.
- 더 고급 소리 스케줄 기능은 `BasicSoundScheduleDemo`, 다중 트랙 녹음·믹싱·변조기 예제는 `BasicMultiTrackAudioRecorderDemo`를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicAMAndMixScheduleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicAMAndMixScheduleDemo](https://psychtoolbox.org/docs/BasicAMAndMixScheduleDemo) · 확인: 2026-12-26 · 관련: [BasicSoundScheduleDemo](BasicSoundScheduleDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio-OpenSlave](../PsychSound/PsychPortAudio-OpenSlave.md), [PsychPortAudio-UseSchedule](../PsychSound/PsychPortAudio-UseSchedule.md)</sub>
