# SoundTrigger — 구형 PsychSound 비동기 녹음·캡처 데모

> 📘 원문 번역본: [SoundTrigger — 원문 충실 번역](../../docs-full-ko/PsychDemos/SoundTrigger.md)

구형 `PsychSound()` 함수의 비동기 소리 녹음과 내부 링 버퍼 캡처 방식을 보여 주는 `PsychObsolete` 소속 테스트·데모입니다.

## 자주 쓰는 예시

```matlab
% PsychObsolete/SoundTrigger.m 소스에서 비동기 링 버퍼 캡처 구조 확인
help SoundTrigger;
edit SoundTrigger;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `duration` | 내부 링 버퍼에 보관할 소리 캡처 용량(초). 용량이 차면 오래된 데이터부터 덮어쓰며 최근 `duration`초 분량만 유지 | 기본값 사용 |

## 주의할 점

- 이 파일은 구형(`PsychObsolete`) 폴더에 위치한 데모입니다. 신규 음성 트리거·녹음 스크립트에서는 `PsychPortAudio` 기반의 `SimpleVoiceTriggerDemo`나 `BasicSoundInputDemo`를 사용합니다.
- 소리 녹음은 MATLAB/PTB 실행과 독립된 백그라운드에서 비동기 동작하므로, 시각 자극 출력이나 응답 수집을 계속하면서 버퍼에 쌓인 오디오 데이터를 수시로 조회해 MATLAB 행렬로 가져올 수 있습니다.
- 전체 녹음 길이를 담는 큰 버퍼로 종료 후 한 번에 읽는 방식(구현 단순·메모리 소모 큼)과, 시행 단위 작은 버퍼를 반복 루프에서 주기적으로 폴링해 파일 기록·실시간 음성 트리거·피드백에 쓰는 방식(메모리 절약) 두 가지를 선택할 수 있습니다. 파일 위치는 `Psychtoolbox/PsychObsolete/SoundTrigger.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SoundTrigger](https://psychtoolbox.org/docs/SoundTrigger) · 확인: 2026-12-26 · 관련: [PsychSound](../PsychSound/PsychSound.md), [SimpleVoiceTriggerDemo](SimpleVoiceTriggerDemo.md), [BasicSoundInputDemo](BasicSoundInputDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
