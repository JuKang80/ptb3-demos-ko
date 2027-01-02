# alGetListenerfv — OpenAL 리스너 부동소수점 벡터 속성 조회

> 📘 원문 번역본: [alGetListenerfv — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListenerfv.md)

OpenAL 리스너(청자)의 방향(`AL.ORIENTATION`)·위치(`AL.POSITION`)·속도(`AL.VELOCITY`) 등 부동소수점 속성(`param`)을 벡터(`values`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
orientation = alGetListenerfv(AL.ORIENTATION); % [atX; atY; atZ; upX; upY; upZ] 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 속성 상수(`AL.ORIENTATION`, `AL.POSITION`, `AL.VELOCITY`, `AL.GAIN` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 6의 `single(NaN(6,1))` 버퍼를 할당한 뒤 값이 채워진 원소(`~isnan`)만 추려 반환하므로, `AL.ORIENTATION`(6개 값)도 한 번에 조회할 수 있습니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListenerfv.m`이며, 단일 스칼라 조회는 `alGetListenerf`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListenerfv](https://psychtoolbox.org/docs/alGetListenerfv) · 확인: 2026-12-25 · 관련: [alListenerfv](alListenerfv.md), [alGetListenerf](alGetListenerf.md), [alGetListener3f](alGetListener3f.md), [alGetListeneriv](alGetListeneriv.md), [MOAL](MOAL.md)</sub>
