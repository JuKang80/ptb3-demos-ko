# alDopplerFactor — OpenAL 도플러 효과 배율 설정

> 📘 원문 번역본: [alDopplerFactor — 원문 충실 번역](../../docs-full-ko/PsychSound/alDopplerFactor.md)

OpenAL 3D 오디오에서 음원과 청자의 상대 속도에 따른 도플러 효과 강도 배율(`value`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL;
alDopplerFactor(1.0); % 기본 도플러 효과 강도 (0.0이면 도플러 효과 끔)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `value` | 도플러 효과에 곱할 배율(`ALfloat`, 0 이상이며 기본 컨텍스트 값은 `1.0`) | 필수 |

## 주의할 점

- `value`에 `0.0`을 전달하면 도플러 효과가 비활성화되며, 음수를 전달하면 OpenAL 오류(`AL.INVALID_VALUE`)가 발생합니다.
- OpenAL 1.1에서는 도플러 계산의 음속 기준을 조정할 때 구식 `alDopplerVelocity` 대신 `alSpeedOfSound`와 함께 사용하는 것이 권장됩니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alDopplerFactor.m`이며 호출 전 `InitializeMatlabOpenAL`이 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/alDopplerFactor](https://psychtoolbox.org/docs/alDopplerFactor) · 확인: 2026-12-25 · 관련: [alSpeedOfSound](alSpeedOfSound.md), [alDopplerVelocity](alDopplerVelocity.md), [alDistanceModel](alDistanceModel.md), [MOAL](MOAL.md)</sub>
