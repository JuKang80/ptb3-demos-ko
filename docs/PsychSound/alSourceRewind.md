# alSourceRewind — OpenAL 음원 재생 위치 초기화

> 📘 원문 번역본: [alSourceRewind — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceRewind.md)

OpenAL 음원(`sid`)을 초기(`AL.INITIAL`) 상태로 되돌리고 재생 위치를 오디오 시작으로 되감는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourceRewind(sourceId); % 음원 재생 위치를 처음으로 되돌림
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 되감을 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |

## 주의할 점

- 재생 중(`AL.PLAYING`)이나 일시 정지(`AL.PAUSED`) 상태의 음원에 호출하면 재생이 멈추고 `AL.INITIAL` 상태로 돌아가며, 다시 소리를 내려면 `alSourcePlay`를 호출해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 하며, 인자 1개를 반드시 전달해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceRewind.m`이며, 여러 음원을 동시에 되감을 때는 `alSourceRewindv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceRewind](https://psychtoolbox.org/docs/alSourceRewind) · 확인: 2026-12-25 · 관련: [alSourceRewindv](alSourceRewindv.md), [alSourcePlay](alSourcePlay.md), [alSourcePause](alSourcePause.md), [alSourceStop](alSourceStop.md), [MOAL](MOAL.md)</sub>
