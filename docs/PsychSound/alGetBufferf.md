# alGetBufferf — OpenAL 버퍼 단일 부동소수점 속성 조회

> 📘 원문 번역본: [alGetBufferf — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBufferf.md)

OpenAL 오디오 버퍼(`bid`)의 단일 부동소수점 속성(`param`) 값을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
value = alGetBufferf(bufferId, param);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 조회할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 조회할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |

## 주의할 점

- 반환값 `value`는 단정밀도(`single`) 스칼라이며, 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBufferf.m`이며, OpenAL 1.1 코어에는 표준 부동소수점 버퍼 속성이 없어 주로 확장 기능 속성을 조회할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBufferf](https://psychtoolbox.org/docs/alGetBufferf) · 확인: 2026-12-25 · 관련: [alBufferf](alBufferf.md), [alGetBuffer3f](alGetBuffer3f.md), [alGetBufferfv](alGetBufferfv.md), [alGetBufferi](alGetBufferi.md), [MOAL](MOAL.md)</sub>
