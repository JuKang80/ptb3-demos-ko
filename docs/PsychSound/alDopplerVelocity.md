# alDopplerVelocity — OpenAL 도플러 전파 속도 설정

> 📘 원문 번역본: [alDopplerVelocity — 원문 충실 번역](../../docs-full-ko/PsychSound/alDopplerVelocity.md)

OpenAL 도플러 효과 계산에 사용하는 전파 속도(`value`)를 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL;
alDopplerVelocity(1.0); % 도플러 전파 속도 설정 (OpenAL 1.1 이전 호환용)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `value` | 도플러 계산에 적용할 전파 속도 배율(`ALfloat`, 양수) | 필수 |

## 주의할 점

- OpenAL 1.1부터는 `alDopplerVelocity`가 더 이상 권장되지 않으므로(deprecated), 새 코드에서는 음속 지정에 `alSpeedOfSound`를, 강도 배율 조정에 `alDopplerFactor`를 사용합니다.
- `value`는 0보다 큰 양수여야 하며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alDopplerVelocity.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alDopplerVelocity](https://psychtoolbox.org/docs/alDopplerVelocity) · 확인: 2026-12-25 · 관련: [alSpeedOfSound](alSpeedOfSound.md), [alDopplerFactor](alDopplerFactor.md), [alDistanceModel](alDistanceModel.md), [MOAL](MOAL.md)</sub>
