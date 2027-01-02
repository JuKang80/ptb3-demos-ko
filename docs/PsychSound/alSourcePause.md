# alSourcePause — OpenAL 음원 재생 일시 정지

> 📘 원문 번역본: [alSourcePause — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcePause.md)

재생 중인 OpenAL 음원(`sid`)을 현재 위치에서 일시 정지(`AL.PAUSED`) 상태로 전환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourcePause(sourceId); % 재생 중인 음원을 현재 위치에서 일시 정지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 일시 정지할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |

## 주의할 점

- 일시 정지된 음원은 `alSourcePlay`를 다시 호출하면 멈춘 지점부터 이어서 재생되며, 처음부터 다시 재생하려면 `alSourceRewind` 또는 `alSourceStop`을 사용합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 하며, 인자 1개를 반드시 전달해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcePause.m`이며, 여러 음원을 동시에 일시 정지할 때는 `alSourcePausev`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcePause](https://psychtoolbox.org/docs/alSourcePause) · 확인: 2026-12-25 · 관련: [alSourcePausev](alSourcePausev.md), [alSourcePlay](alSourcePlay.md), [alSourceStop](alSourceStop.md), [alSourceRewind](alSourceRewind.md), [MOAL](MOAL.md)</sub>
