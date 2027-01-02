# alSourceStopv — 여러 OpenAL 음원 동시 정지

> 📘 원문 번역본: [alSourceStopv — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceStopv.md)

여러 OpenAL 음원(`sids`)의 재생을 한 번의 호출로 동시에 멈추고 정지(`AL.STOPPED`) 상태로 전환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceIds = [sourceId1, sourceId2];
alSourceStopv(length(sourceIds), sourceIds); % 여러 음원을 동시에 정지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ns` | 정지할 음원 개수(`ALsizei`, `sids`의 원소 수 이하) | 필수 |
| `sids` | 정지할 OpenAL 음원 ID 벡터(`alGenSources` 반환값, 내부에서 `uint32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `sids`를 `uint32(sids)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 하며, 현재 위치를 유지한 채 멈추려면 `alSourcePausev`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceStopv.m`이며, 단일 음원만 정지할 때는 `alSourceStop`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceStopv](https://psychtoolbox.org/docs/alSourceStopv) · 확인: 2026-12-25 · 관련: [alSourceStop](alSourceStop.md), [alSourcePlayv](alSourcePlayv.md), [alSourcePausev](alSourcePausev.md), [alSourceRewindv](alSourceRewindv.md), [MOAL](MOAL.md)</sub>
