# alGetListeneri — OpenAL 리스너 단일 정수 속성 조회

> 📘 원문 번역본: [alGetListeneri — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListeneri.md)

OpenAL 리스너(청자)의 단일 정수 속성(`param`)을 `int32` 스칼라로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
value = alGetListeneri(param); % 지정한 리스너 정수 속성 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 정수 속성 상수(`ALenum`) | 필수 |

## 주의할 점

- 반환값 `value`는 `int32` 스칼라이며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListeneri.m`이며, OpenAL 1.1 표준 리스너 속성은 대부분 부동소수점이므로 확장 기능 속성을 조회하거나 정수형이 필요할 때 주로 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListeneri](https://psychtoolbox.org/docs/alGetListeneri) · 확인: 2026-12-25 · 관련: [alListeneri](alListeneri.md), [alGetListener3i](alGetListener3i.md), [alGetListeneriv](alGetListeneriv.md), [alGetListenerf](alGetListenerf.md), [MOAL](MOAL.md)</sub>
