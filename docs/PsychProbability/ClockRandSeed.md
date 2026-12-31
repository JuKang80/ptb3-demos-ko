# ClockRandSeed — 현재 시각 기반 난수 생성기 시드 초기화

> 📘 원문 번역본: [ClockRandSeed — 원문 충실 번역](../../docs-full-ko/PsychProbability/ClockRandSeed.md)

현재 시각이나 운영체제 난수원을 이용해 MATLAB/GNU Octave의 난수 생성기 시드(seed)를 초기화합니다. 반환된 `seed`를 기록했다가 다시 입력하면 동일한 난수 시퀀스를 재현할 수 있습니다.

## 자주 쓰는 예시

```matlab
[seed, whichGen] = ClockRandSeed;
[seed, whichGen] = ClockRandSeed(12345);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `seed` | 직접 지정할 난수 시드 값 | 현재 시각·운영체제 난수원으로 자동 초기화 |
| `whichGen` | 사용할 난수 생성기 식별자 | 기본 생성기(Mersenne-Twister) 사용 |

## 주의할 점

- `rng()`를 지원하는 환경에서는 `seed` 생략 시 `rng('shuffle')`로 초기화하며, 미지원 환경에서는 Octave의 `'reset'`(`/dev/urandom`·고해상도 시계) 또는 구버전 MATLAB의 `fix(1e6*sum(clock))` 폴백을 사용합니다.
- 구버전 MATLAB 폴백이 `100*sum(clock)` 대신 `fix(1e6*sum(clock))`을 쓰는 이유는 빠른 연속 호출 시 시드 중복을 줄이고, 정수화로 파일 기록(`'%.0f'`)·재현 시 반올림 오차를 막기 위함입니다.
- 실험 조건을 정확히 재현해야 한다면 반환된 `seed`와 `whichGen`을 결과 파일에 함께 저장합니다.

---
<sub>출처: [psychtoolbox.org/docs/ClockRandSeed](https://psychtoolbox.org/docs/ClockRandSeed) · 확인: 2026-12-26 · 관련: [Shuffle](Shuffle.md), [NRandPerm](NRandPerm.md), [RandSample](RandSample.md)</sub>
