# alSource3f — OpenAL 음원 부동소수점 3성분 속성 설정

> 📘 원문 번역본: [alSource3f — 원문 충실 번역](../../docs-full-ko/PsychSound/alSource3f.md)

OpenAL 음원(`sid`)의 3D 위치(`AL.POSITION`)·이동 속도(`AL.VELOCITY`)·지향 방향(`AL.DIRECTION`) 등 3성분 부동소수점 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSource3f(sourceId, AL.POSITION, 1.5, 0.0, -2.0); % 음원을 3D 공간 좌표에 배치
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 3성분 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION` 등) | 필수 |
| `value1` | 첫 번째 부동소수점 성분(예: X 좌표·속도·방향) | 필수 |
| `value2` | 두 번째 부동소수점 성분(예: Y 좌표·속도·방향) | 필수 |
| `value3` | 세 번째 부동소수점 성분(예: Z 좌표·속도·방향) | 필수 |

## 주의할 점

- 내부적으로 `moalcore`를 호출하므로 5개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 배열로 한 번에 전달할 때는 `alSourcefv`를, 단일 부동소수점 속성(`AL.GAIN`, `AL.PITCH` 등) 설정에는 `alSourcef`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSource3f.m`이며, 설정한 값은 `alGetSource3f`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSource3f](https://psychtoolbox.org/docs/alSource3f) · 확인: 2026-12-25 · 관련: [alGetSource3f](alGetSource3f.md), [alSourcefv](alSourcefv.md), [alSourcef](alSourcef.md), [alSource3i](alSource3i.md), [MOAL](MOAL.md)</sub>
