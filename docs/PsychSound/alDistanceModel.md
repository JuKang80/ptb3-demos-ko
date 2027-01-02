# alDistanceModel — OpenAL 거리 감쇠 모델 설정

> 📘 원문 번역본: [alDistanceModel — 원문 충실 번역](../../docs-full-ko/PsychSound/alDistanceModel.md)

3D 오디오에서 음원과 청자 사이의 거리에 따라 소리가 줄어드는 거리 감쇠 모델(`distanceModel`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alDistanceModel(AL.INVERSE_DISTANCE_CLAMPED); % 기본 역거리 감쇠 모델
alDistanceModel(AL.NONE);                     % 거리 감쇠 비활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `distanceModel` | 적용할 거리 감쇠 모델 상수 (`AL.NONE`, `AL.INVERSE_DISTANCE`, `AL.INVERSE_DISTANCE_CLAMPED`, `AL.LINEAR_DISTANCE`, `AL.LINEAR_DISTANCE_CLAMPED`, `AL.EXPONENT_DISTANCE`, `AL.EXPONENT_DISTANCE_CLAMPED`) | 필수 |

## 주의할 점

- `AL.NONE`을 지정하면 거리에 따른 음량 감쇠 계산을 생략해 모든 음원이 거리와 무관한 크기로 재생됩니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alDistanceModel.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alDistanceModel](https://psychtoolbox.org/docs/alDistanceModel) · 확인: 2026-12-25 · 관련: [alDopplerFactor](alDopplerFactor.md), [alSpeedOfSound](alSpeedOfSound.md), [alSourcef](alSourcef.md), [MOAL](MOAL.md)</sub>
