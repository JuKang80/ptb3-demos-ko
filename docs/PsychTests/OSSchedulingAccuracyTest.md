# OSSchedulingAccuracyTest — 운영체제 스케줄링 정확도 테스트

- 원문: https://psychtoolbox.org/docs/OSSchedulingAccuracyTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
OSSchedulingAccuracyTest([configFile][, duration=60])
```

CPU에서 코드를 실행하는 운영체제 스케줄링 정확도를 테스트해요. 즉 Psychtoolbox와 Matlab/Octave 스크립팅 언어 코드예요.

- `configFile` — 벤치마크 설정 파일 이름이에요. 지정하지 않으면 Psychtoolbox/PsychTests/TestConfigurations/ 폴더의 fliptimingdefaultconfig.mat 파일을 합리적인 기본 테스트 설정으로 써요.
- `duration` — 테스트 지속 시간(초)이에요. 기본값은 60초예요.

원본 파일은 `Psychtoolbox/PsychTests/OSSchedulingAccuracyTest.m`이에요.

[역주] 원문은 "operating systems scheduling"으로 적어요. operating system's scheduling의 표기예요.
