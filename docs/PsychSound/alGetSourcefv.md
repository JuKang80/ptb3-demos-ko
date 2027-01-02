# alGetSourcefv — OpenAL 음원 부동소수점 벡터 속성 조회

> 📘 원문 번역본: [alGetSourcefv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetSourcefv.md)

OpenAL 음원(`sid`)의 위치(`AL.POSITION`)·속도(`AL.VELOCITY`)·지향 방향(`AL.DIRECTION`) 등 부동소수점 속성(`param`)을 벡터(`values`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourcePos = alGetSourcefv(sourceId, AL.POSITION); % 음원 3D 위치 벡터 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 조회할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 조회할 음원 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION`, `AL.GAIN` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 6의 `single(NaN(6,1))` 버퍼를 할당한 뒤 값이 채워진 원소(`~isnan`)만 추려 반환하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetSourcefv.m`이며, 단일 스칼라 조회는 `alGetSourcef`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetSourcefv](https://psychtoolbox.org/docs/alGetSourcefv) · 확인: 2026-12-25 · 관련: [alSourcefv](alSourcefv.md), [alGetSourcef](alGetSourcef.md), [alGetSource3f](alGetSource3f.md), [alGetSourceiv](alGetSourceiv.md), [MOAL](MOAL.md)</sub>
