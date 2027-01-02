# alSourceRewindv — 여러 OpenAL 음원 동시 되감기

> 📘 원문 번역본: [alSourceRewindv — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceRewindv.md)

여러 OpenAL 음원(`sids`)을 한 번의 호출로 동시에 초기(`AL.INITIAL`) 상태로 되돌려 재생 위치를 처음으로 되감는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceIds = [sourceId1, sourceId2];
alSourceRewindv(length(sourceIds), sourceIds); % 여러 음원의 재생 위치를 처음으로 되감기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ns` | 되감을 음원 개수(`ALsizei`, `sids`의 원소 수 이하) | 필수 |
| `sids` | 되감을 OpenAL 음원 ID 벡터(`alGenSources` 반환값, 내부에서 `uint32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `sids`를 `uint32(sids)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 전달해야 합니다.
- 되감긴 음원은 `AL.INITIAL` 상태로 멈춰 있으므로, 처음부터 다시 재생하려면 `alSourcePlayv` 또는 `alSourcePlay`를 호출해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceRewindv.m`이며, 단일 음원만 되감을 때는 `alSourceRewind`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceRewindv](https://psychtoolbox.org/docs/alSourceRewindv) · 확인: 2026-12-25 · 관련: [alSourceRewind](alSourceRewind.md), [alSourcePlayv](alSourcePlayv.md), [alSourcePausev](alSourcePausev.md), [alSourceStopv](alSourceStopv.md), [MOAL](MOAL.md)</sub>
