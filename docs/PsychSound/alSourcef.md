# alSourcef — OpenAL 음원 단일 부동소수점 속성 설정

> 📘 원문 번역본: [alSourcef — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcef.md)

OpenAL 음원(`sid`)의 음량(`AL.GAIN`)·재생 피치(`AL.PITCH`)·거리 감쇠 계수(`AL.ROLLOFF_FACTOR`) 등 단일 부동소수점 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourcef(sourceId, AL.GAIN, 0.75);  % 음원 음량(게인)을 0.75로 설정
alSourcef(sourceId, AL.PITCH, 1.0);  % 음원 재생 피치를 기본 속도(1.0)로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 부동소수점 속성 상수(`AL.GAIN`, `AL.PITCH`, `AL.MIN_GAIN`, `AL.MAX_GAIN`, `AL.REFERENCE_DISTANCE`, `AL.ROLLOFF_FACTOR`, `AL.MAX_DISTANCE` 등) | 필수 |
| `value` | 설정할 부동소수점 스칼라 값(`ALfloat`) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 3개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 3D 위치·속도 등 3성분 속성은 `alSource3f` 또는 `alSourcefv`로, 반복 재생(`AL.LOOPING`)이나 버퍼 연결(`AL.BUFFER`) 같은 정수 속성은 `alSourcei`로 설정합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcef.m`이며, 설정한 값은 `alGetSourcef`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcef](https://psychtoolbox.org/docs/alSourcef) · 확인: 2026-12-25 · 관련: [alGetSourcef](alGetSourcef.md), [alSource3f](alSource3f.md), [alSourcefv](alSourcefv.md), [alSourcei](alSourcei.md), [MOAL](MOAL.md)</sub>
