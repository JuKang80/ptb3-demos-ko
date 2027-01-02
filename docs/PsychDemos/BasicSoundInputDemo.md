# BasicSoundInputDemo — PsychPortAudio 오디오 녹음 기본 데모

> 📘 원문 번역본: [BasicSoundInputDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BasicSoundInputDemo.md)

`PsychPortAudio`로 기본 입력 장치에서 소리를 녹음하고, 캡처 중 파형을 MATLAB 그림 창에 그린 뒤 녹음이 끝나면 기본 출력 장치로 재생하는 기본 데모입니다.

## 자주 쓰는 예시

```matlab
BasicSoundInputDemo;                          % 파일 저장 없이 키 입력까지 녹음 후 재생
BasicSoundInputDemo('recorded.wav', 0.05, 5); % 진폭 0.05 초과 시 시작, 최대 5초 WAV 저장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `wavfilename` | 녹음한 소리를 저장할 `.wav` 파일 이름 (생략 시 디스크에 저장하지 않음) | `[]` |
| `voicetrigger` | 녹음 시작을 대기할 음량 진폭 임계값 (`0`이면 즉시 녹음 시작) | `0` |
| `maxsecs` | 최대 녹음 시간(초, `inf`이면 키를 누를 때까지 녹음) | `inf` |
| `device` | 사용할 오디오 카드의 장치 인덱스 (`[]`이면 자동 선택) | `[]` |
| `reqlatencyclass` | 오디오 캡처용 `reqlatencyclass` 덮어쓰기 값 (`[]`이면 표준 저지연·고정밀 설정) | `[]` |
| `channels` | 입력·출력에 사용할 오디오 채널 수 | `2` |

## 주의할 점

- 일반 오디오 캡처 흐름을 보여 주는 기본 예제이므로, 엄격한 저지연 녹음·타이밍이 필요하면 `help InitializePsychSound` 문서를 참고해 장치와 레이턴시 모드를 별도로 구성해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundInputDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BasicSoundInputDemo](https://psychtoolbox.org/docs/BasicSoundInputDemo) · 확인: 2026-12-26 · 관련: [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [SimpleVoiceTriggerDemo](SimpleVoiceTriggerDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio-GetAudioData](../PsychSound/PsychPortAudio-GetAudioData.md)</sub>
