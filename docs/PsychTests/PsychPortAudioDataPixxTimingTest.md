# PsychPortAudioDataPixxTimingTest — DataPixx 기반 PsychPortAudio 타이밍 테스트

> 📘 원문 번역본: [PsychPortAudioDataPixxTimingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PsychPortAudioDataPixxTimingTest.md)

VPixx DataPixx 장치를 이용해 `PsychPortAudio` 사운드 드라이버의 소리 시작 타이밍 정확도와 출력 지연을 10회 시행으로 자동 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
PsychPortAudioDataPixxTimingTest;                      % 기본 설정(1초 대기, 예약 시작 정확도)으로 측정
PsychPortAudioDataPixxTimingTest(1, 0, -1, 0, 0.02);   % 즉시 시작 모드로 절대 지연 측정 (임계값 0.02)
PsychPortAudioDataPixxTimingTest(0.5, 1, 2, 0.005);    % 2번 오디오 장치에 5 ms 지연 편향 보정 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `waitTime` | 소리 재생 전 대기 시간(초) | `1` |
| `exactstart` | `0`: 즉시 시작해 절대 지연 측정, `1`: 예약된 소리 시작 시각의 정확도 측정 | `1` |
| `deviceid` | 출력 오디오 장치 인덱스(`-1`: 자동 선택, `0` 이상: `PsychPortAudio('GetDevices')` 장치 지정) | `-1` |
| `latbias` | 실측으로 구한 하드웨어 고유 지연 편향 보정값(초) | `0` |
| `triggerLevel` | DataPixx가 소리 시작을 감지할 오디오 신호 진폭 임계값(`exactstart=0`일 때 기본값 `0.01`, 그 외 자동 보정) | `0.01` 또는 자동 보정 |
| `reqlatencyclass` | `PsychPortAudio` 지연·독점 접근 등급(`2`: 저지연·고정밀 배타적 접근) | `2` |

## 주의할 점

- VPixx DataPixx를 USB로 컴퓨터에 연결하고, 사운드 카드의 라인 출력(line-out)과 DataPixx의 라인 입력(line-in)을 오디오 케이블로 직접 연결해야 측정할 수 있습니다.
- 테스트 중 실시간 스케줄링을 위해 `Priority(MaxPriority(0))`를 사용하며, 오디오 환경에 따라 `triggerLevel` 임계값을 조정해야 소리 시작 시점을 정확히 포착합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/PsychPortAudioDataPixxTimingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudioDataPixxTimingTest](https://psychtoolbox.org/docs/PsychPortAudioDataPixxTimingTest) · 확인: 2026-12-25 · 관련: [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychPortAudio('GetDevices')](../PsychSound/PsychPortAudio-GetDevices.md), [PsychDataPixx](../PsychHardware/PsychDataPixx.md), [PsychPortAudioTimingTest](PsychPortAudioTimingTest.md)</sub>
