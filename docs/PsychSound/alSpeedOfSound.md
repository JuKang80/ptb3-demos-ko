# alSpeedOfSound — OpenAL 도플러 계산용 음속 설정

> 📘 원문 번역본: [alSpeedOfSound — 원문 충실 번역](../../docs-full-ko/PsychSound/alSpeedOfSound.md)

OpenAL 3D 오디오의 도플러 효과 계산에 사용되는 매질 내 음속(`value`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL;
alSpeedOfSound(343.3); % 공기 중 기본 음속(m/s)으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `value` | 도플러 계산에 적용할 양의 음속 값(`ALfloat`, OpenAL 기본값 `343.3`) | 필수 |

## 주의할 점

- `value`는 음원·리스너의 속도(`AL.VELOCITY`)와 동일한 거리·시간 단위로 지정해야 하며, `0` 이하의 값을 전달하면 OpenAL 오류(`AL.INVALID_VALUE`)가 발생합니다.
- OpenAL 1.1에서는 구식 `alDopplerVelocity` 대신 `alSpeedOfSound`와 `alDopplerFactor` 조합을 사용하는 것이 권장됩니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSpeedOfSound.m`이며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSpeedOfSound](https://psychtoolbox.org/docs/alSpeedOfSound) · 확인: 2026-12-25 · 관련: [alDopplerFactor](alDopplerFactor.md), [alDopplerVelocity](alDopplerVelocity.md), [alDistanceModel](alDistanceModel.md), [MOAL](MOAL.md)</sub>
