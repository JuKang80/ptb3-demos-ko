# alSourcePlay — OpenAL 음원 재생 시작·재개

> 📘 원문 번역본: [alSourcePlay — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourcePlay.md)

OpenAL 음원(`sid`)을 재생(`AL.PLAYING`) 상태로 전환해 버퍼에 연결된 오디오를 출력하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourcePlay(sourceId); % 지정한 OpenAL 음원 재생 시작 또는 일시 정지 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 재생할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |

## 주의할 점

- 일시 정지(`AL.PAUSED`) 상태의 음원에 호출하면 멈춘 지점부터 이어서 재생되고, 이미 재생 중인 음원에 다시 호출하면 처음부터 다시 재생합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `alSourcei(..., AL.BUFFER, bufferId)` 또는 `alSourceQueueBuffers`로 오디오 버퍼를 연결해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourcePlay.m`이며, 여러 음원을 동시에 시작할 때는 `alSourcePlayv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourcePlay](https://psychtoolbox.org/docs/alSourcePlay) · 확인: 2026-12-25 · 관련: [alSourcePlayv](alSourcePlayv.md), [alSourcePause](alSourcePause.md), [alSourceStop](alSourceStop.md), [alSourceRewind](alSourceRewind.md), [MOAL](MOAL.md)</sub>
