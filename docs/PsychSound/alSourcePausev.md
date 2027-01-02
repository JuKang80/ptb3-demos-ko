# alSourcePausev — 여러 OpenAL 음원 동시 일시 정지

> 📘 원문 번역본: [alSourcePausev — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcePausev.md)

재생 중인 여러 OpenAL 음원(`sids`)을 한 번의 호출로 동시에 일시 정지(`AL.PAUSED`) 상태로 전환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceIds = [sourceId1, sourceId2];
alSourcePausev(length(sourceIds), sourceIds); % 여러 음원을 동시에 일시 정지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ns` | 일시 정지할 음원 개수(`ALsizei`, `sids`의 원소 수 이하) | 필수 |
| `sids` | 일시 정지할 OpenAL 음원 ID 벡터(`alGenSources` 반환값, 내부에서 `uint32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `sids`를 `uint32(sids)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 하며, 일시 정지한 음원은 `alSourcePlayv` 또는 `alSourcePlay`로 이어서 재생할 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcePausev.m`이며, 단일 음원만 일시 정지할 때는 `alSourcePause`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcePausev](https://psychtoolbox.org/docs/alSourcePausev) · 확인: 2026-12-25 · 관련: [alSourcePause](alSourcePause.md), [alSourcePlayv](alSourcePlayv.md), [alSourceStopv](alSourceStopv.md), [alSourceRewindv](alSourceRewindv.md), [MOAL](MOAL.md)</sub>
