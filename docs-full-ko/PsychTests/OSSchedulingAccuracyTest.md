# OSSchedulingAccuracyTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OSSchedulingAccuracyTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OSSchedulingAccuracyTest — 운영체제 CPU 스케줄링 정확도 테스트](../../docs/PsychTests/OSSchedulingAccuracyTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
OSSchedulingAccuracyTest([configFile][, duration=60])
```

CPU에서 코드가 실행될 때, 즉 Psychtoolbox와 MATLAB/Octave 스크립트 언어 코드 실행에 대한 운영체제 스케줄링의 정확도를 테스트합니다.

- `'configFile'`: 벤치마크 구성 파일의 파일 이름입니다. 지정하지 않으면 합리적인 기본 테스트 구성을 위해 `Psychtoolbox/PsychTests/TestConfigurations/` 폴더의 `fliptimingdefaultconfig.mat` 파일이 사용됩니다.
- `'duration'`: 테스트 실행 시간(초)입니다. 기본값은 60초입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/OSSchedulingAccuracyTest.m`
