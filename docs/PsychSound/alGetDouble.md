# alGetDouble — OpenAL 배정밀도 상태 값 조회

> 📘 원문 번역본: [alGetDouble — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetDouble.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 배정밀도 부동소수점(`double`) 값을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
soundSpeed = alGetDouble(AL.SPEED_OF_SOUND); % 현재 음속 설정값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`AL.DOPPLER_FACTOR`, `AL.SPEED_OF_SOUND` 등) | 필수 |

## 주의할 점

- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 벡터 형태의 배정밀도 조회는 `alGetDoublev`를, 다른 자료형 상태 조회는 `alGetBoolean`·`alGetInteger`·`alGetFloat`을 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetDouble.m`이며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetDouble](https://psychtoolbox.org/docs/alGetDouble) · 확인: 2026-12-25 · 관련: [alGetDoublev](alGetDoublev.md), [alGetFloat](alGetFloat.md), [alGetInteger](alGetInteger.md), [alGetBoolean](alGetBoolean.md), [MOAL](MOAL.md)</sub>
