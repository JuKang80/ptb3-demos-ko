# alGetListeneriv — OpenAL 리스너 정수 벡터 속성 조회

> 📘 원문 번역본: [alGetListeneriv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListeneriv.md)

OpenAL 리스너(청자)의 속성(`param`)을 `int32` 벡터(`values`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
listenerPos = alGetListeneriv(AL.POSITION); % 리스너 3D 위치를 정수 벡터로 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.ORIENTATION` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 32의 `int32` 버퍼를 `intmax`로 채워 `moalcore`에 전달한 뒤 값이 기록된 원소(`values ~= intmax`)만 추려 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListeneriv.m`이며, 소수점 정밀도가 필요한 리스너 벡터 속성 조회에는 `alGetListenerfv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListeneriv](https://psychtoolbox.org/docs/alGetListeneriv) · 확인: 2026-12-25 · 관련: [alListeneriv](alListeneriv.md), [alGetListeneri](alGetListeneri.md), [alGetListener3i](alGetListener3i.md), [alGetListenerfv](alGetListenerfv.md), [MOAL](MOAL.md)</sub>
