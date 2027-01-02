# alSourceQueueBuffers — OpenAL 음원 큐에 오디오 버퍼 추가

> 📘 원문 번역본: [alSourceQueueBuffers — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceQueueBuffers.md)

OpenAL 음원(`sid`)의 재생 대기열(queue)에 하나 이상의 오디오 버퍼(`bids`)를 순서대로 추가하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourceQueueBuffers(sourceId, length(bufferIds), bufferIds); % 음원 큐에 버퍼 등록
alSourcePlay(sourceId); % 큐에 담긴 버퍼를 순서대로 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 버퍼를 추가할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `numEntries` | 큐에 추가할 버퍼 개수(`ALsizei`) | 필수 |
| `bids` | 추가할 OpenAL 버퍼 ID 벡터(`alGenBuffers` 반환값, 내부에서 `uint32`로 변환) | 필수 |

## 주의할 점

- 큐에 등록하는 모든 버퍼는 동일한 오디오 형식(채널 수·비트 깊이·샘플레이트)을 가져야 하며, `alSourcei(..., AL.BUFFER, bufferId)`로 정적 버퍼가 연결된 음원에는 큐잉을 섞어 쓸 수 없습니다.
- 래퍼 내부에서 `bids`를 `uint32(bids)`로 변환해 `moalcore`에 전달하며, 3개 인자를 모두 전달해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceQueueBuffers.m`이며, 재생이 끝난 버퍼를 큐에서 꺼낼 때는 `alSourceUnqueueBuffers`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceQueueBuffers](https://psychtoolbox.org/docs/alSourceQueueBuffers) · 확인: 2026-12-25 · 관련: [alSourceUnqueueBuffers](alSourceUnqueueBuffers.md), [alBufferData](alBufferData.md), [alGenBuffers](alGenBuffers.md), [alSourcePlay](alSourcePlay.md), [MOAL](MOAL.md)</sub>
