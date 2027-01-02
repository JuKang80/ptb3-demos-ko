# alGetBufferi — OpenAL 버퍼 단일 정수 속성 조회

> 📘 원문 번역본: [alGetBufferi — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetBufferi.md)

OpenAL 오디오 버퍼(`bid`)의 단일 정수 속성(`param`, 예: 샘플레이트·비트 깊이·채널 수·바이트 크기)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sampleRate = alGetBufferi(bufferId, AL.FREQUENCY); % 버퍼 샘플레이트(Hz) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 속성을 조회할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `param` | 조회할 버퍼 속성 상수(`AL.FREQUENCY`, `AL.BITS`, `AL.CHANNELS`, `AL.SIZE` 등) | 필수 |

## 주의할 점

- 반환값 `value`는 `int32` 스칼라이며, 내부적으로 `moalcore`를 호출하므로 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetBufferi.m`이며, 여러 정수 값을 벡터로 조회할 때는 `alGetBufferiv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetBufferi](https://psychtoolbox.org/docs/alGetBufferi) · 확인: 2026-12-25 · 관련: [alBufferi](alBufferi.md), [alGetBuffer3i](alGetBuffer3i.md), [alGetBufferiv](alGetBufferiv.md), [alGetBufferf](alGetBufferf.md), [MOAL](MOAL.md)</sub>
