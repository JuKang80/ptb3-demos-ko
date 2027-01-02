# alGetBufferfv — OpenAL 버퍼 부동소수점 벡터 속성 조회

> 📘 원문 번역본: [alGetBufferfv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBufferfv.md)

OpenAL 오디오 버퍼(`bid`)의 속성(`param`)을 부동소수점 벡터(`values`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
values = alGetBufferfv(bufferId, param);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 조회할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 조회할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 6의 `single(NaN(6,1))` 버퍼를 할당한 뒤 값이 채워진 원소(`~isnan`)만 추려 반환하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBufferfv.m`이며, 주로 OpenAL 확장 기능에서 정의한 벡터형 버퍼 속성을 조회할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBufferfv](https://psychtoolbox.org/docs/alGetBufferfv) · 확인: 2026-12-25 · 관련: [alBufferfv](alBufferfv.md), [alGetBufferf](alGetBufferf.md), [alGetBuffer3f](alGetBuffer3f.md), [alGetBufferiv](alGetBufferiv.md), [MOAL](MOAL.md)</sub>
