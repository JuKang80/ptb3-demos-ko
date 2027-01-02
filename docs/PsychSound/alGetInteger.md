# alGetInteger — OpenAL 정수 상태 값 조회

> 📘 원문 번역본: [alGetInteger — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetInteger.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 정수(`int`) 값을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
distanceModel = alGetInteger(AL.DISTANCE_MODEL); % 현재 거리 감쇠 모델 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`AL.DISTANCE_MODEL`, `AL.DOPPLER_FACTOR`, `AL.SPEED_OF_SOUND` 등) | 필수 |

## 주의할 점

- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 벡터 형태의 정수 조회는 `alGetIntegerv`를, 다른 자료형 상태 조회는 `alGetBoolean`·`alGetFloat`·`alGetDouble`을 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetInteger.m`이며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetInteger](https://psychtoolbox.org/docs/alGetInteger) · 확인: 2026-12-25 · 관련: [alGetIntegerv](alGetIntegerv.md), [alGetFloat](alGetFloat.md), [alGetDouble](alGetDouble.md), [alGetBoolean](alGetBoolean.md), [MOAL](MOAL.md)</sub>
