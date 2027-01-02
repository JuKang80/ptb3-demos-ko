# alGetBufferiv — OpenAL 버퍼 정수 벡터 속성 조회

> 📘 원문 번역본: [alGetBufferiv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBufferiv.md)

OpenAL 오디오 버퍼(`bid`)의 정수 속성(`param`)을 벡터(`values`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
values = alGetBufferiv(bufferId, AL.FREQUENCY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 조회할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 조회할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 32의 `int32` 버퍼를 `intmax`로 채워 `moalcore`에 전달한 뒤 값이 기록된 원소(`values ~= intmax`)만 추려 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBufferiv.m`이며, 단일 정수 속성은 `alGetBufferi`로도 조회할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBufferiv](https://psychtoolbox.org/docs/alGetBufferiv) · 확인: 2026-12-25 · 관련: [alBufferiv](alBufferiv.md), [alGetBufferi](alGetBufferi.md), [alGetBuffer3i](alGetBuffer3i.md), [alGetBufferfv](alGetBufferfv.md), [MOAL](MOAL.md)</sub>
