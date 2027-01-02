# alGetSource3f — OpenAL 음원 부동소수점 3성분 속성 조회

> 📘 원문 번역본: [alGetSource3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetSource3f.md)

OpenAL 음원(`sid`)의 위치·속도·지향 방향처럼 부동소수점 3개 값으로 구성된 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
[posX, posY, posZ] = alGetSource3f(sourceId, AL.POSITION); % 음원 3D 위치 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 조회할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 조회할 음원 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 단정밀도(`single`) 출력 변수를 할당해 `[value1, value2, value3]`을 반환하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetSource3f.m`이며, 벡터 1개로 받고 싶을 때는 `alGetSourcefv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetSource3f](https://psychtoolbox.org/docs/alGetSource3f) · 확인: 2026-12-25 · 관련: [alSource3f](alSource3f.md), [alGetSourcef](alGetSourcef.md), [alGetSourcefv](alGetSourcefv.md), [alGetSource3i](alGetSource3i.md), [MOAL](MOAL.md)</sub>
