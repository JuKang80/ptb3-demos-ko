# alGetSourcef — OpenAL 음원 단일 부동소수점 속성 조회

> 📘 원문 번역본: [alGetSourcef — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetSourcef.md)

OpenAL 음원(`sid`)의 게인(`AL.GAIN`)·피치(`AL.PITCH`)·재생 시간 오프셋(`AL.SEC_OFFSET`) 등 단일 부동소수점 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceGain = alGetSourcef(sourceId, AL.GAIN); % 음원 게인(음량) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 조회할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 조회할 음원 부동소수점 속성 상수(`AL.GAIN`, `AL.PITCH`, `AL.SEC_OFFSET`, `AL.ROLLOFF_FACTOR` 등) | 필수 |

## 주의할 점

- 반환값 `value`는 단정밀도(`single`) 스칼라이며, 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetSourcef.m`이며, 3D 위치·속도·방향 속성은 `alGetSource3f`나 `alGetSourcefv`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetSourcef](https://psychtoolbox.org/docs/alGetSourcef) · 확인: 2026-12-25 · 관련: [alSourcef](alSourcef.md), [alGetSource3f](alGetSource3f.md), [alGetSourcefv](alGetSourcefv.md), [alGetSourcei](alGetSourcei.md), [MOAL](MOAL.md)</sub>
