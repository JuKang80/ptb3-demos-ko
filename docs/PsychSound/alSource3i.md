# alSource3i — OpenAL 음원 정수 3성분 속성 설정

> 📘 원문 번역본: [alSource3i — 원문 충실 번역](../../docs-full-ko/PsychSound/alSource3i.md)

OpenAL 음원(`sid`)의 3D 위치(`AL.POSITION`)·이동 속도(`AL.VELOCITY`)·지향 방향(`AL.DIRECTION`) 등 3성분 속성(`param`)을 정수 3개로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSource3i(sourceId, AL.POSITION, 1, 0, -2); % 음원 3D 위치를 정수로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION` 등) | 필수 |
| `value1` | 첫 번째 정수 성분(예: X 좌표·속도·방향) | 필수 |
| `value2` | 두 번째 정수 성분(예: Y 좌표·속도·방향) | 필수 |
| `value3` | 세 번째 정수 성분(예: Z 좌표·속도·방향) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 5개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 소수점 정밀도가 필요한 위치·속도·방향 설정에는 `alSource3f`를, 벡터 배열 전달에는 `alSourceiv`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSource3i.m`이며, 설정한 값은 `alGetSource3i`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSource3i](https://psychtoolbox.org/docs/alSource3i) · 확인: 2026-12-25 · 관련: [alGetSource3i](alGetSource3i.md), [alSource3f](alSource3f.md), [alSourcei](alSourcei.md), [alSourceiv](alSourceiv.md), [MOAL](MOAL.md)</sub>
