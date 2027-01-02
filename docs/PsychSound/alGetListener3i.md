# alGetListener3i — OpenAL 리스너 정수 3성분 속성 조회

> 📘 원문 번역본: [alGetListener3i — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListener3i.md)

OpenAL 리스너(청자)의 위치나 속도처럼 3개 값으로 구성된 속성(`param`)을 `int32` 스칼라 3개로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
[posX, posY, posZ] = alGetListener3i(AL.POSITION); % 리스너 3D 위치를 정수로 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 `int32` 출력 변수를 할당해 `[value1, value2, value3]`을 반환하며, 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListener3i.m`이며, 소수점 정밀도가 필요한 위치·속도 조회에는 `alGetListener3f`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListener3i](https://psychtoolbox.org/docs/alGetListener3i) · 확인: 2026-12-25 · 관련: [alListener3i](alListener3i.md), [alGetListener3f](alGetListener3f.md), [alGetListeneri](alGetListeneri.md), [alGetListeneriv](alGetListeneriv.md), [MOAL](MOAL.md)</sub>
