# alSourcei — OpenAL 음원 단일 정수 속성 설정

> 📘 원문 번역본: [alSourcei — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcei.md)

OpenAL 음원(`sid`)의 버퍼 연결(`AL.BUFFER`)·반복 재생(`AL.LOOPING`)·상대 좌표 모드(`AL.SOURCE_RELATIVE`) 등 단일 정수 속성(`param`)을 설정하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourcei(sourceId, AL.BUFFER, bufferId);   % 음원에 오디오 버퍼 연결
alSourcei(sourceId, AL.LOOPING, AL.TRUE);   % 반복 재생 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 설정할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 설정할 음원 정수 속성 상수(`AL.BUFFER`, `AL.LOOPING`, `AL.SOURCE_RELATIVE`, `AL.CONE_INNER_ANGLE`, `AL.CONE_OUTER_ANGLE` 등) | 필수 |
| `value` | 설정할 정수 스칼라 값(`ALint`, 예: `bufferId`, `AL.TRUE`, `AL.FALSE`) | 필수 |

## 주의할 점

- `AL.BUFFER`로 정적 버퍼를 연결하거나 해제(`0` 전달)하려면 음원이 정지(`AL.STOPPED`) 또는 초기(`AL.INITIAL`) 상태여야 합니다.
- 내부적으로 `moalcore`를 호출하므로 3개 인자를 모두 전달해야 하며, 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcei.m`이며, 설정한 값은 `alGetSourcei`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcei](https://psychtoolbox.org/docs/alSourcei) · 확인: 2026-12-24 · 관련: [alGetSourcei](alGetSourcei.md), [alSource3i](alSource3i.md), [alSourceiv](alSourceiv.md), [alSourcef](alSourcef.md), [MOAL](MOAL.md)</sub>
