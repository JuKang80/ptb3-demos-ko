# alBufferiv — OpenAL 버퍼 정수 벡터 속성 설정

> 📘 원문 번역본: [alBufferiv — 원문 충실 번역](../../docs-full-ko/PsychSound/alBufferiv.md)

OpenAL 오디오 버퍼(`bid`)의 속성(`param`)을 정수 배열(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alBufferiv(bufferId, param, values);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 설정할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 설정할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |
| `values` | 속성에 지정할 정수 값 벡터(`const ALint*`) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `int32(values)`로 32비트 정수 변환해 `moalcore`에 전달하며, 3개 인자를 모두 넘겨야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alBufferiv.m`이며, 주로 OpenAL 확장 기능에서 정의한 정수 벡터 버퍼 속성을 설정할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alBufferiv](https://psychtoolbox.org/docs/alBufferiv) · 확인: 2026-12-25 · 관련: [alBufferi](alBufferi.md), [alBuffer3i](alBuffer3i.md), [alBufferfv](alBufferfv.md), [alGetBufferiv](alGetBufferiv.md), [MOAL](MOAL.md)</sub>
