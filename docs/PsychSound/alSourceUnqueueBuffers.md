# alSourceUnqueueBuffers — OpenAL 음원 큐에서 완료 버퍼 제거

> 📘 원문 번역본: [alSourceUnqueueBuffers — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceUnqueueBuffers.md)

OpenAL 음원(`sid`)의 재생 대기열(queue)에서 재생이 끝난 오디오 버퍼를 지정한 개수(`numEntries`)만큼 분리하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
processedCount = alGetSourcei(sourceId, AL.BUFFERS_PROCESSED);
alSourceUnqueueBuffers(sourceId, processedCount, zeros(1, processedCount, 'uint32')); % 처리 완료된 버퍼 제거
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 버퍼를 제거할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |
| `numEntries` | 큐에서 제거할 처리 완료 버퍼 개수(`ALsizei`) | 필수 |
| `bids` | OpenAL C 함수의 출력 버퍼 자리로 전달할 `uint32` 배열(최소 `numEntries` 길이) | 필수 |

## 주의할 점

- 아직 재생이 끝나지 않은 버퍼는 분리할 수 없으므로, 먼저 `alGetSourcei(sourceId, AL.BUFFERS_PROCESSED)`로 처리 완료된 개수를 확인한 뒤 그 이하로 `numEntries`를 지정해야 합니다.
- MOAL 래퍼는 출력 인자를 반환하지 않고 내부에서 `bids = uint32(bids)`로 복사해 `moalcore`에 전달하므로, 호출 측 변수의 `bids`에는 분리된 버퍼 ID가 갱신되지 않습니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceUnqueueBuffers.m`이며, 큐에 버퍼를 추가할 때는 `alSourceQueueBuffers`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceUnqueueBuffers](https://psychtoolbox.org/docs/alSourceUnqueueBuffers) · 확인: 2026-12-25 · 관련: [alSourceQueueBuffers](alSourceQueueBuffers.md), [alGetSourcei](alGetSourcei.md), [alSourceStop](alSourceStop.md), [MOAL](MOAL.md)</sub>
