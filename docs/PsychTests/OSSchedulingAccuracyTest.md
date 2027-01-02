# OSSchedulingAccuracyTest — 운영체제 CPU 스케줄링 정확도 테스트

> 📘 원문 번역본: [OSSchedulingAccuracyTest — 원문 충실 번역](../../docs-full-ko/PsychTests/OSSchedulingAccuracyTest.md)

Psychtoolbox와 MATLAB/Octave 스크립트 코드가 CPU에서 실행될 때 운영체제의 스레드 스케줄링 정확도와 지연 분포를 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
OSSchedulingAccuracyTest;             % 기본 설정 파일로 60초 동안 스케줄링 정확도 측정
OSSchedulingAccuracyTest([], 30);     % 기본 설정 파일로 30초 동안 측정
OSSchedulingAccuracyTest(configFile, 120);  % 사용자 지정 .mat 설정 파일로 120초 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `configFile` | 벤치마크 설정이 담긴 `.mat` 파일 경로 | `PsychTests/TestConfigurations/fliptimingdefaultconfig.mat` |
| `duration` | 테스트 실행 시간(초) | `60` |

## 주의할 점

- 실행 중 명령 창에서 테스트에 적용할 `Priority` 수준을 대화형으로 입력받으며, 측정이 끝나면 자동으로 `Priority(0)`으로 복귀하고 지연 히스토그램을 표시합니다.
- 높은 `Priority` 수준으로 긴 시간(`duration`) 실행하면 측정 중 운영체제 UI 응답이 일시적으로 느려질 수 있으므로, 먼저 짧은 시간으로 동작을 확인하는 것이 안전합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/OSSchedulingAccuracyTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OSSchedulingAccuracyTest](https://psychtoolbox.org/docs/OSSchedulingAccuracyTest) · 확인: 2026-12-25 · 관련: [Priority](../PsychBasic/Priority.md), [GetSecsTest](GetSecsTest.md), [AnalyzeTiming](AnalyzeTiming.md), [LoadGenerator](LoadGenerator.md)</sub>
