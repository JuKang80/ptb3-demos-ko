# alListenerfv — OpenAL 리스너 부동소수점 벡터 속성 설정

> 📘 원문 번역본: [alListenerfv — 원문 충실 번역](../../docs-full-ko/PsychSound/alListenerfv.md)

OpenAL 리스너(청자)의 바라보는 방향(`AL.ORIENTATION`)·위치(`AL.POSITION`)·속도(`AL.VELOCITY`) 등 부동소수점 속성(`param`)을 벡터(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alListenerfv(AL.ORIENTATION, [0, 0, -1, 0, 1, 0]); % 앞쪽(-Z)을 보고 위쪽(+Y)이 머리 방향
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 설정할 리스너 속성 상수(`AL.ORIENTATION`, `AL.POSITION`, `AL.VELOCITY`, `AL.GAIN` 등) | 필수 |
| `values` | 설정할 부동소수점 값 벡터(`AL.ORIENTATION`은 `[atX, atY, atZ, upX, upY, upZ]` 6원소) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `single(values)`로 변환해 `moalcore`에 전달하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alListenerfv.m`이며, 설정한 값은 `alGetListenerfv`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alListenerfv](https://psychtoolbox.org/docs/alListenerfv) · 확인: 2026-12-25 · 관련: [alGetListenerfv](alGetListenerfv.md), [alListenerf](alListenerf.md), [alListener3f](alListener3f.md), [alListeneriv](alListeneriv.md), [MOAL](MOAL.md)</sub>
