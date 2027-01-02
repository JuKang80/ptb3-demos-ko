# alGetSource3i — OpenAL 음원 정수 3성분 속성 조회

> 📘 원문 번역본: [alGetSource3i — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetSource3i.md)

OpenAL 음원(`sid`)의 위치·속도·지향 방향 등 3개 값으로 구성된 속성(`param`)을 `int32` 스칼라 3개로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
[posX, posY, posZ] = alGetSource3i(sourceId, AL.POSITION); % 음원 3D 위치를 정수로 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 조회할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 조회할 음원 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 `int32` 출력 변수를 할당해 `[value1, value2, value3]`을 반환하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetSource3i.m`이며, 소수점 정밀도가 필요한 위치·속도·방향 조회에는 `alGetSource3f`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetSource3i](https://psychtoolbox.org/docs/alGetSource3i) · 확인: 2026-12-25 · 관련: [alSource3i](alSource3i.md), [alGetSource3f](alGetSource3f.md), [alGetSourcei](alGetSourcei.md), [alGetSourceiv](alGetSourceiv.md), [MOAL](MOAL.md)</sub>
