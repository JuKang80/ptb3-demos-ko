# testsampletime — 눈 위치 샘플링 함수 타이밍 테스트

> 📘 원문 번역본: [testsampletime — 원문 충실 번역](../../docs-full-ko/PsychContributed/testsampletime.md)

EyeLink의 `NewFloatSampleAvailable`과 `NewestFloatSample`을 사용해 시선 샘플링 간격, 기록 시작 후 첫 샘플 수신 지연, EDF 타임스탬프 동기화 정밀도를 측정하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
% EyelinkTests 폴더의 타이밍 벤치마크 스크립트 실행
testsampletime;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(스크립트)* | 별도 인자 없이 실행하며, 초기 캘리브레이션 후 `O` 키를 눌러 응시 표적 테스트를 진행 | — |

## 주의할 점

- 1부는 샘플 간격(EyeLink 타임스탬프 4 ms 간격 vs `GetSecs` 수신 시각 변동), 2부는 기록 시작부터 첫 샘플 수신까지의 실시간 피드백 지연 상한(약 15~17 ms 수준), 3부는 EDF 타임스탬프와 `SYNCTIME` 기준 지연을 점검합니다.
- 캘리브레이션을 생략하고 순수 타이밍만 측정하는 모드를 선택할 수 있으며, 측정 결과는 MATLAB 명령 창에 출력됩니다.

---
<sub>출처: [psychtoolbox.org/docs/testsampletime](https://psychtoolbox.org/docs/testsampletime) · 확인: 2026-12-26 · 관련: [Eyelink](../PsychHardware/Eyelink.md), [Eyelink('NewFloatSampleAvailable')](../PsychHardware/Eyelink-NewFloatSampleAvailable.md), [Eyelink('NewestFloatSample')](../PsychHardware/Eyelink-NewestFloatSample.md)</sub>
