# alGetListenerf — OpenAL 리스너 단일 부동소수점 속성 조회

> 📘 원문 번역본: [alGetListenerf — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetListenerf.md)

OpenAL 리스너(청자)의 마스터 게인(`AL.GAIN`) 등 단일 부동소수점 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
masterGain = alGetListenerf(AL.GAIN); % 현재 리스너 전체 음량(게인) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 리스너 단일 부동소수점 속성 상수(`AL.GAIN` 등) | 필수 |

## 주의할 점

- 반환값 `value`는 단정밀도(`single`) 스칼라이며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetListenerf.m`이며, 위치·속도·방향 등 다성분 속성은 `alGetListener3f`나 `alGetListenerfv`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetListenerf](https://psychtoolbox.org/docs/alGetListenerf) · 확인: 2026-12-25 · 관련: [alListenerf](alListenerf.md), [alGetListener3f](alGetListener3f.md), [alGetListenerfv](alGetListenerfv.md), [alGetListeneri](alGetListeneri.md), [MOAL](MOAL.md)</sub>
