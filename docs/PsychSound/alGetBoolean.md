# alGetBoolean — OpenAL 불리언 상태 값 조회

> 📘 원문 번역본: [alGetBoolean — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBoolean.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 불리언(`ALboolean`) 값을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
stateFlag = alGetBoolean(param); % 지정한 상태 상수의 불리언 값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`ALenum`) | 필수 |

## 주의할 점

- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 배열 인터페이스나 다른 자료형으로 전역 상태를 조회할 때는 `alGetBooleanv`, `alGetInteger`, `alGetFloat`, `alGetDouble`을 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBoolean.m`이며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBoolean](https://psychtoolbox.org/docs/alGetBoolean) · 확인: 2026-12-25 · 관련: [alGetBooleanv](alGetBooleanv.md), [alGetInteger](alGetInteger.md), [alGetFloat](alGetFloat.md), [alGetDouble](alGetDouble.md), [MOAL](MOAL.md)</sub>
