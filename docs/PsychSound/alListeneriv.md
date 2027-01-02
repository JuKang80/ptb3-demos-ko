# alListeneriv — OpenAL 리스너 정수 벡터 속성 설정

> 📘 원문 번역본: [alListeneriv — 원문 충실 번역](../../docs-full-ko/PsychSound/alListeneriv.md)

OpenAL 리스너(청자)의 속성(`param`)을 정수 벡터(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alListeneriv(AL.POSITION, [0, 0, 0]); % 리스너 3D 위치를 정수 벡터로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 설정할 리스너 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.ORIENTATION` 등) | 필수 |
| `values` | 설정할 정수 값 벡터(내부에서 `int32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `int32(values)`로 변환해 `moalcore`에 전달하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alListeneriv.m`이며, 소수점 정밀도가 필요한 리스너 벡터 속성 설정에는 `alListenerfv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alListeneriv](https://psychtoolbox.org/docs/alListeneriv) · 확인: 2026-12-25 · 관련: [alGetListeneriv](alGetListeneriv.md), [alListeneri](alListeneri.md), [alListener3i](alListener3i.md), [alListenerfv](alListenerfv.md), [MOAL](MOAL.md)</sub>
