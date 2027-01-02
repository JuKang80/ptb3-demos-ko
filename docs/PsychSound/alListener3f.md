# alListener3f — OpenAL 리스너 부동소수점 3성분 속성 설정

> 📘 원문 번역본: [alListener3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alListener3f.md)

OpenAL 리스너(청자)의 3D 위치(`AL.POSITION`)나 이동 속도(`AL.VELOCITY`)처럼 3개 성분으로 구성된 부동소수점 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alListener3f(AL.POSITION, 0.0, 0.0, 0.0); % 리스너를 3D 원점에 배치
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `param` | 설정할 리스너 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY` 등) | 필수 |
| `value1` | 첫 번째 부동소수점 성분(예: X 좌표 또는 X 속도) | 필수 |
| `value2` | 두 번째 부동소수점 성분(예: Y 좌표 또는 Y 속도) | 필수 |
| `value3` | 세 번째 부동소수점 성분(예: Z 좌표 또는 Z 속도) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 4개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 6개 값이 필요한 리스너 방향(`AL.ORIENTATION`)이나 벡터 배열 전달에는 `alListenerfv`를, 단일 스칼라(`AL.GAIN`) 설정에는 `alListenerf`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alListener3f.m`이며, 설정한 값은 `alGetListener3f`로 조회할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/alListener3f](https://psychtoolbox.org/docs/alListener3f) · 확인: 2026-12-25 · 관련: [alGetListener3f](alGetListener3f.md), [alListenerfv](alListenerfv.md), [alListenerf](alListenerf.md), [alListener3i](alListener3i.md), [MOAL](MOAL.md)</sub>
