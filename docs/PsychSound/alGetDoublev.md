# alGetDoublev — OpenAL 배정밀도 상태 벡터 조회

> 📘 원문 번역본: [alGetDoublev — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetDoublev.md)

지정한 OpenAL 전역 상태 매개변수(`param`)의 배정밀도 부동소수점(`double`) 값을 벡터(`data`)로 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
dopplerFactor = alGetDoublev(AL.DOPPLER_FACTOR); % 현재 도플러 계수 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 조회할 OpenAL 상태 상수(`AL.DOPPLER_FACTOR`, `AL.SPEED_OF_SOUND` 등) | 필수 |

## 주의할 점

- 래퍼 내부에서 길이 6의 `double(NaN(6,1))` 버퍼를 할당한 뒤 값이 채워진 원소(`~isnan`)만 추려 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetDoublev.m`이며, 단일 스칼라 조회는 `alGetDouble`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetDoublev](https://psychtoolbox.org/docs/alGetDoublev) · 확인: 2026-12-25 · 관련: [alGetDouble](alGetDouble.md), [alGetFloatv](alGetFloatv.md), [alGetIntegerv](alGetIntegerv.md), [alGetBooleanv](alGetBooleanv.md), [MOAL](MOAL.md)</sub>
