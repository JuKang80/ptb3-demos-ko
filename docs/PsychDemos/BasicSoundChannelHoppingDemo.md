# BasicSoundChannelHoppingDemo — 다채널 오디오 출력 순회 데모

> 📘 원문 번역본: [BasicSoundChannelHoppingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicSoundChannelHoppingDemo.md)

다채널 사운드카드를 마스터로 열고 오디오 슬레이브 장치를 이용해 각 출력 채널(스피커)에 모노 비프음을 차례로 재생하는 데모입니다.

## 자주 쓰는 예시

```matlab
BasicSoundChannelHoppingDemo;       % 첫 번째 적합 오디오 장치의 출력 채널 순회
BasicSoundChannelHoppingDemo(6);    % 출력 채널이 6개인 첫 장치를 찾아 순회
BasicSoundChannelHoppingDemo(8, 2); % 2번 장치에서 8개 출력 채널을 차례로 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `nrChannels` | 순회할 출력 채널 수 (`device` 생략 시 해당 채널 수를 지원하는 첫 장치 탐색) | `[]` |
| `device` | 사용할 오디오 장치 인덱스 (`[]`이면 `nrChannels`에 맞는 장치 또는 첫 장치 선택) | `[]` |

## 주의할 점

- 다채널 스피커 배선과 출력 채널 매핑을 빠르게 점검할 때 유용하며, 실행 중 아무 키나 누르고 있으면 종료합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundChannelHoppingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicSoundChannelHoppingDemo](https://psychtoolbox.org/docs/BasicSoundChannelHoppingDemo) · 확인: 2026-12-26 · 관련: [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio-OpenSlave](../PsychSound/PsychPortAudio-OpenSlave.md), [PsychPortAudio-GetDevices](../PsychSound/PsychPortAudio-GetDevices.md)</sub>
