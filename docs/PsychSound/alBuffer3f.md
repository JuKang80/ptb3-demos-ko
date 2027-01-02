# alBuffer3f — OpenAL 버퍼 부동소수점 3성분 속성 설정

> 📘 원문 번역본: [alBuffer3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alBuffer3f.md)

OpenAL 오디오 버퍼(`bid`)에 부동소수점 3개 값으로 구성된 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alBuffer3f(bufferId, param, value1, value2, value3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 설정할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 설정할 OpenAL 버퍼 속성 상수(`ALenum`) | 필수 |
| `value1` | 속성의 첫 번째 부동소수점 값(`ALfloat`) | 필수 |
| `value2` | 속성의 두 번째 부동소수점 값(`ALfloat`) | 필수 |
| `value3` | 속성의 세 번째 부동소수점 값(`ALfloat`) | 필수 |

## 주의할 점

- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alBuffer3f.m`이며 내부적으로 `moalcore`를 호출하므로 5개 인자를 모두 전달해야 합니다.
- OpenAL 1.1 코어에는 표준 3성분 버퍼 속성이 없어 주로 확장 기능에서 정의한 버퍼 속성을 설정할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alBuffer3f](https://psychtoolbox.org/docs/alBuffer3f) · 확인: 2026-12-25 · 관련: [alBufferf](alBufferf.md), [alBufferfv](alBufferfv.md), [alBuffer3i](alBuffer3i.md), [alGetBuffer3f](alGetBuffer3f.md), [MOAL](MOAL.md)</sub>
