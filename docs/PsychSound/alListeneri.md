# alListeneri — OpenAL 리스너 단일 정수 속성 설정

> 📘 원문 번역본: [alListeneri — 원문 충실 번역](../../docs-full-ko/PsychSound/alListeneri.md)

OpenAL 리스너(청자)의 단일 정수 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alListeneri(param, value); % 지정한 리스너 정수 속성 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 설정할 리스너 정수 속성 상수(`ALenum`) | 필수 |
| `value` | 설정할 정수 스칼라 값(`ALint`) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- OpenAL 1.1 표준 리스너 속성은 대부분 부동소수점이므로 확장 기능 속성을 설정하거나 정수형이 필요할 때 주로 사용하며, 일반 음량(`AL.GAIN`) 설정에는 `alListenerf`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alListeneri.m`이며, 설정한 값은 `alGetListeneri`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alListeneri](https://psychtoolbox.org/docs/alListeneri) · 확인: 2026-12-25 · 관련: [alGetListeneri](alGetListeneri.md), [alListener3i](alListener3i.md), [alListeneriv](alListeneriv.md), [alListenerf](alListenerf.md), [MOAL](MOAL.md)</sub>
