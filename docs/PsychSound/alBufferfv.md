# alBufferfv — OpenAL 버퍼 부동소수점 벡터 속성 설정

> 📘 원문 번역본: [alBufferfv — 원문 충실 번역](../../docs-full-ko/PsychSound/alBufferfv.md)

OpenAL 오디오 버퍼(`bid`)의 속성(`param`)을 부동소수점 배열(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alBufferfv(bufferId, param, values);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 설정할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 설정할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |
| `values` | 속성에 지정할 부동소수점 값 벡터(`const ALfloat*`) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `single(values)`로 단정밀도 변환해 `moalcore`에 전달하며, 3개 인자를 모두 넘겨야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alBufferfv.m`이며, 주로 OpenAL 확장 기능에서 정의한 벡터형 버퍼 속성을 설정할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alBufferfv](https://psychtoolbox.org/docs/alBufferfv) · 확인: 2026-12-25 · 관련: [alBufferf](alBufferf.md), [alBuffer3f](alBuffer3f.md), [alBufferiv](alBufferiv.md), [alGetBufferfv](alGetBufferfv.md), [MOAL](MOAL.md)</sub>
