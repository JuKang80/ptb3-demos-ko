# alSourcePlayv — 여러 OpenAL 음원 동시 재생

> 📘 원문 번역본: [alSourcePlayv — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcePlayv.md)

여러 OpenAL 음원(`sids`)을 한 번의 호출로 동시에 재생(`AL.PLAYING`) 상태로 전환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceIds = [sourceId1, sourceId2];
alSourcePlayv(length(sourceIds), sourceIds); % 여러 음원을 동시에 재생 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ns` | 재생할 음원 개수(`ALsizei`, `sids`의 원소 수 이하) | 필수 |
| `sids` | 재생할 OpenAL 음원 ID 벡터(`alGenSources` 반환값, 내부에서 `uint32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `sids`를 `uint32(sids)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 전달해야 합니다.
- 여러 음원을 개별적으로 `alSourcePlay` 호출할 때 생기는 시차를 줄여 동기화된 동시 재생을 시작할 때 유용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcePlayv.m`이며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcePlayv](https://psychtoolbox.org/docs/alSourcePlayv) · 확인: 2026-12-25 · 관련: [alSourcePlay](alSourcePlay.md), [alSourcePausev](alSourcePausev.md), [alSourceStopv](alSourceStopv.md), [alSourceRewindv](alSourceRewindv.md), [MOAL](MOAL.md)</sub>
