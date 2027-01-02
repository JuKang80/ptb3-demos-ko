# alSourceiv — OpenAL 음원 정수 벡터 속성 설정

> 📘 원문 번역본: [alSourceiv — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceiv.md)

OpenAL 음원(`sid`)의 3D 위치(`AL.POSITION`)·이동 속도(`AL.VELOCITY`)·지향 방향(`AL.DIRECTION`) 등 속성(`param`)을 정수 벡터(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourceiv(sourceId, AL.POSITION, [0, 0, -2]); % 음원 3D 좌표를 정수 벡터로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION`, `AL.LOOPING` 등) | 필수 |
| `values` | 설정할 정수 값 벡터(내부에서 `int32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `int32(values)`로 변환해 `moalcore`에 전달하므로 3개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceiv.m`이며, 소수점 정밀도가 필요한 음원 벡터 속성 설정에는 `alSourcefv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceiv](https://psychtoolbox.org/docs/alSourceiv) · 확인: 2026-12-25 · 관련: [alGetSourceiv](alGetSourceiv.md), [alSourcei](alSourcei.md), [alSource3i](alSource3i.md), [alSourcefv](alSourcefv.md), [MOAL](MOAL.md)</sub>
