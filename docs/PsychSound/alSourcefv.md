# alSourcefv — OpenAL 음원 부동소수점 벡터 속성 설정

> 📘 원문 번역본: [alSourcefv — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcefv.md)

OpenAL 음원(`sid`)의 3D 위치(`AL.POSITION`)·이동 속도(`AL.VELOCITY`)·지향 방향(`AL.DIRECTION`) 등 부동소수점 속성(`param`)을 벡터(`values`)로 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourcePos = [1.5, 0.0, -2.0];
alSourcefv(sourceId, AL.POSITION, sourcePos); % 음원 3D 좌표를 벡터로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 속성 상수(`AL.POSITION`, `AL.VELOCITY`, `AL.DIRECTION`, `AL.GAIN` 등) | 필수 |
| `values` | 설정할 부동소수점 값 벡터(내부에서 `single`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `values`를 `single(values)`로 변환해 `moalcore`에 전달하므로 3개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcefv.m`이며, 설정한 값은 `alGetSourcefv`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcefv](https://psychtoolbox.org/docs/alSourcefv) · 확인: 2026-12-25 · 관련: [alGetSourcefv](alGetSourcefv.md), [alSource3f](alSource3f.md), [alSourcef](alSourcef.md), [alSourceiv](alSourceiv.md), [MOAL](MOAL.md)</sub>
