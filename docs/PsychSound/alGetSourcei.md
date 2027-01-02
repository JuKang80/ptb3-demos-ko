# alGetSourcei — OpenAL 음원 단일 정수 속성 조회

> 📘 원문 번역본: [alGetSourcei — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetSourcei.md)

OpenAL 음원(`sid`)의 재생 상태(`AL.SOURCE_STATE`)·연결된 버퍼(`AL.BUFFER`)·반복 여부(`AL.LOOPING`) 등 단일 정수 속성(`param`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
state = alGetSourcei(sourceId, AL.SOURCE_STATE); % 음원 재생 상태 조회 (예: AL.PLAYING)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 속성을 조회할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `param` | 조회할 음원 정수 속성 상수(`AL.SOURCE_STATE`, `AL.BUFFER`, `AL.LOOPING`, `AL.BUFFERS_QUEUED`, `AL.BUFFERS_PROCESSED` 등) | 필수 |

## 주의할 점

- 반환값 `value`는 `int32` 스칼라이며, 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetSourcei.m`이며, 정수 벡터 속성은 `alGetSourceiv`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetSourcei](https://psychtoolbox.org/docs/alGetSourcei) · 확인: 2026-12-25 · 관련: [alSourcei](alSourcei.md), [alGetSource3i](alGetSource3i.md), [alGetSourceiv](alGetSourceiv.md), [alGetSourcef](alGetSourcef.md), [MOAL](MOAL.md)</sub>
