# alListenerf — OpenAL 리스너 단일 부동소수점 속성 설정

> 📘 원문 번역본: [alListenerf — 원문 충실 번역](../../docs-full-ko/PsychSound/alListenerf.md)

OpenAL 리스너(청자)의 마스터 게인(`AL.GAIN`) 등 단일 부동소수점 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alListenerf(AL.GAIN, 0.8); % 리스너 전체 음량(게인)을 0.8로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 설정할 리스너 부동소수점 속성 상수(예: `AL.GAIN`) | 필수 |
| `value` | 설정할 부동소수점 값(`AL.GAIN`의 경우 0 이상의 스칼라) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 위치·속도 등 3성분 속성은 `alListener3f`로, 방향(`AL.ORIENTATION`) 등 벡터 속성은 `alListenerfv`로 설정합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alListenerf.m`이며, 설정한 값은 `alGetListenerf`로 조회할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/alListenerf](https://psychtoolbox.org/docs/alListenerf) · 확인: 2026-12-25 · 관련: [alGetListenerf](alGetListenerf.md), [alListener3f](alListener3f.md), [alListenerfv](alListenerfv.md), [alListeneri](alListeneri.md), [MOAL](MOAL.md)</sub>
