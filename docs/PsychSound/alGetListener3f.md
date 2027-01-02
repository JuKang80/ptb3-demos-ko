# alGetListener3f — OpenAL 리스너 부동소수점 3성분 속성 조회

> 📘 원문 번역본: [alGetListener3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListener3f.md)

OpenAL 리스너(청자)의 위치나 속도처럼 부동소수점 3개 값으로 구성된 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
[posX, posY, posZ] = alGetListener3f(AL.POSITION); % 리스너 3D 위치 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 단정밀도(`single`) 출력 변수를 할당해 `[value1, value2, value3]`을 반환하며, 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListener3f.m`이며, 6성분 방향(`AL.ORIENTATION`)이나 벡터 형태 조회는 `alGetListenerfv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListener3f](https://psychtoolbox.org/docs/alGetListener3f) · 확인: 2026-12-25 · 관련: [alListener3f](alListener3f.md), [alGetListenerf](alGetListenerf.md), [alGetListenerfv](alGetListenerfv.md), [alGetListener3i](alGetListener3i.md), [MOAL](MOAL.md)</sub>
