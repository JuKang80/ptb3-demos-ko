# DelayedSoundFeedbackDemo — 지연 제어 오디오 피드백 데모

> 📘 원문 번역본: [DelayedSoundFeedbackDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DelayedSoundFeedbackDemo.md)

`PsychPortAudio`로 기본 녹음 장치에서 소리를 캡처한 뒤 지정한 지연 시간만큼 늦춰 기본 출력 장치로 재생하는 지연 오디오 피드백 데모입니다.

## 자주 쓰는 예시

```matlab
DelayedSoundFeedbackDemo;                           % 기본 150ms 지연, 반이중 모드(duplex=0) 실행
DelayedSoundFeedbackDemo(0, 1, 96000);              % 최저 지연 요청, 전이중 모드, 96kHz 샘플링
DelayedSoundFeedbackDemo(50, 0, 48000, 10, [], 2);  % 50ms 지연, Windows minLatency 10ms 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `reqlatency` | 소리 입력과 출력 사이의 목표 피드백 지연 시간 (ms, `0`이면 최저 지연 요청) | `150` |
| `duplex` | 오디오 동작 모드 (`0`: 반이중 2회/심플렉스, `1`: 전이중 full-duplex) | `0` |
| `freq` | 샘플링 주파수 (Hz) | `48000` |
| `minLatency` | 최소 지연 하한 및 안정성 튜닝값 (ms, Windows에서 주로 사용하며 비Windows는 자동 선택) | `10` |
| `device` | 사용할 사운드카드 장치 인덱스 | `[]` (자동 선택) |
| `channels` | 입력·출력 오디오 채널 수 | `2` |

## 주의할 점

- 정확한 피드백 타이밍이 필요한 실험에서는 반드시 외부 측정 장비로 실제 입력-출력 지연을 직접 검증해야 합니다.
- 하드웨어·OS 조합에 따라 `duplex=0`과 `duplex=1` 중 하나만 안정적으로 동작하며, 샘플링 주파수를 높이면 최소 지연은 줄지만 시스템 부하와 음 끊김(글리치) 위험이 커집니다.
- 최저 지연을 위해 가장 공격적인 지연 모드(`latmode=4`)를 사용하므로 다른 오디오 앱에 영향을 줄 수 있으며, 플랫폼별 저지연 튜닝은 `help InitializePsychSound`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/DelayedSoundFeedbackDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DelayedSoundFeedbackDemo](https://psychtoolbox.org/docs/DelayedSoundFeedbackDemo) · 확인: 2026-12-26 · 관련: [BasicSoundInputDemo](BasicSoundInputDemo.md), [BasicSoundOutputDemo](BasicSoundOutputDemo.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
