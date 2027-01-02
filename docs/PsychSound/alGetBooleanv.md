# alGetBooleanv — OpenAL 불리언 상태 값 조회 (배열 인터페이스)

> 📘 원문 번역본: [alGetBooleanv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBooleanv.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 불리언 값을 `uint8` 스칼라로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
stateFlag = alGetBooleanv(param); % 지정한 상태 상수의 불리언 값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`ALenum`) | 필수 |

## 주의할 점

- 래퍼 내부에서 `uint8([0,0])` 출력 버퍼를 할당해 `moalcore`를 호출한 뒤 첫 번째 원소(`data(1)`)를 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBooleanv.m`이며, 단일 값 반환 인터페이스는 `alGetBoolean`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBooleanv](https://psychtoolbox.org/docs/alGetBooleanv) · 확인: 2026-12-25 · 관련: [alGetBoolean](alGetBoolean.md), [alGetIntegerv](alGetIntegerv.md), [alGetFloatv](alGetFloatv.md), [alGetDoublev](alGetDoublev.md), [MOAL](MOAL.md)</sub>
