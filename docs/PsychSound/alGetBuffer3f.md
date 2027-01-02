# alGetBuffer3f — OpenAL 버퍼 부동소수점 3성분 속성 조회

> 📘 원문 번역본: [alGetBuffer3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBuffer3f.md)

OpenAL 오디오 버퍼(`bid`)에서 부동소수점 3개 값으로 구성된 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
[value1, value2, value3] = alGetBuffer3f(bufferId, param);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 조회할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 조회할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |

## 주의할 점

- 래퍼 내부에서 단정밀도(`single`) 출력 변수를 할당해 `[value1, value2, value3]`을 반환하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBuffer3f.m`이며, OpenAL 1.1 코어에는 표준 3성분 버퍼 속성이 없어 주로 확장 기능 속성을 조회할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBuffer3f](https://psychtoolbox.org/docs/alGetBuffer3f) · 확인: 2026-12-25 · 관련: [alBuffer3f](alBuffer3f.md), [alGetBufferf](alGetBufferf.md), [alGetBufferfv](alGetBufferfv.md), [alGetBuffer3i](alGetBuffer3i.md), [MOAL](MOAL.md)</sub>
