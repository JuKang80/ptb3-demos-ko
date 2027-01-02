# alGetIntegerv — OpenAL 정수 상태 벡터 조회

> 📘 원문 번역본: [alGetIntegerv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetIntegerv.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 정수 값을 `int32` 벡터(`data`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
distanceModel = alGetIntegerv(AL.DISTANCE_MODEL); % 현재 거리 감쇠 모델 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`AL.DISTANCE_MODEL` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 32의 `int32` 버퍼를 `intmax`로 채워 `moalcore`에 전달한 뒤 값이 기록된 원소(`data ~= intmax`)만 추려 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetIntegerv.m`이며, 단일 스칼라 조회는 `alGetInteger`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetIntegerv](https://psychtoolbox.org/docs/alGetIntegerv) · 확인: 2026-12-25 · 관련: [alGetInteger](alGetInteger.md), [alGetFloatv](alGetFloatv.md), [alGetDoublev](alGetDoublev.md), [alGetBooleanv](alGetBooleanv.md), [MOAL](MOAL.md)</sub>
