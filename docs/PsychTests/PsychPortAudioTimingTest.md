# PsychPortAudioTimingTest — PsychPortAudio 소리 시작 타이밍 테스트

> 📘 원문 번역본: [PsychPortAudioTimingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PsychPortAudioTimingTest.md)

화면의 흑백 전환과 동기화해 10회 신호음을 출력하며 `PsychPortAudio`의 소리 시작 지연과 타이밍 신뢰도를 외부 측정 장비(포토다이오드·마이크·오실로스코프 또는 DataPixx)로 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
PsychPortAudioTimingTest;                                 % 기본 예약 시작 모드로 10회 시행 실행
PsychPortAudioTimingTest(0, -1, 0, [], 1, 0.02);          % DataPixx로 즉시 시작 절대 지연 자동 측정
PsychPortAudioTimingTest(1, -1, 0, [], 2, 0.05, 2);       % DataPixx 캡처 파형을 그려 triggerLevel 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `exactstart` | `0`: 즉시 시작해 절대 지연 측정, `1`: 예약된 소리 시작 시각의 정확도 측정 | `1` |
| `deviceid` | 출력 오디오 장치 인덱스(`-1`: 자동 선택, `0` 이상: `PsychPortAudio('GetDevices')` 장치 지정) | `-1` |
| `latbias` | 실측으로 구한 하드웨어 고유 지연 편향 보정값(초) | `0` |
| `waitframes` | 신호음과 화면 깜빡임 전 대기할 VBL 주사 간격 수 | 안전한 기본값 자동 설정 |
| `useDPixx` | `0`: DataPixx 미사용, `1`: DataPixx로 실제 시청각 시작 시각 차이 자동 측정, `2`: 캡처 파형까지 함께 플롯 | `0` |
| `triggerLevel` | DataPixx가 소리 시작을 감지할 진폭 임계값(`exactstart=0`일 때 기본값 `0.01`, 그 외 자동 보정; 실무 권장 범위 `0.01~0.1`) | `0.01` 또는 자동 보정 |
| `reqlatencyclass` | `PsychPortAudio` 지연·독점 접근 등급(`2`: 저지연·고정밀 배타적 접근) | `2` |

## 주의할 점

- DataPixx 없이 실측하려면 CRT 왼쪽 위 모서리에 부착한 포토다이오드, 스피커용 마이크, 두 신호를 기록할 오실로스코프가 필요하며, 최적 결과를 위해 `help InitializePsychSound` 안내에 따라 오디오 시스템을 먼저 설정합니다.
- DataPixx 측정 시 오디오 시작 편차가 `PsychPortAudio` 보고치보다 비정상적으로 낮거나 `0`에 가까우면 `triggerLevel`이 너무 낮아 잡음에 트리거된 것이므로 값을 높여야 합니다. 반대로 임계값이 너무 높으면 신호를 감지하지 못해 스크립트가 대기 상태에 멈출 수 있으므로 `useDPixx = 2`로 파형을 보며 조정합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/PsychPortAudioTimingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudioTimingTest](https://psychtoolbox.org/docs/PsychPortAudioTimingTest) · 확인: 2026-12-25 · 관련: [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio('GetDevices')](../PsychSound/PsychPortAudio-GetDevices.md), [PsychPortAudioDataPixxTimingTest](PsychPortAudioDataPixxTimingTest.md), [Datapixx](../PsychHardware/Datapixx.md)</sub>
