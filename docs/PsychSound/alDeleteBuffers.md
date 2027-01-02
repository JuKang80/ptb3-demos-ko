# alDeleteBuffers — OpenAL 오디오 버퍼 삭제

> 📘 원문 번역본: [alDeleteBuffers — 원문 충실 번역](../../docs-full-ko/PsychSound/alDeleteBuffers.md)

`alGenBuffers`로 생성한 OpenAL 오디오 버퍼 `n`개를 삭제하고 메모리를 해제하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
alSourceStop(sourceId);
alSourcei(sourceId, AL.BUFFER, 0); % 소스에서 버퍼 연결 해제
alDeleteBuffers(1, bufferId);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 삭제할 버퍼 개수(`ALsizei`) | 필수 |
| `buffers` | 삭제할 OpenAL 버퍼 ID 스칼라 또는 벡터(`const ALuint*`) | 필수 |

## 주의할 점

- 소스에 연결되어 있거나 재생 중인 버퍼는 삭제할 수 없으므로, 먼저 `alSourceStop`과 `alSourcei(sourceId, AL.BUFFER, 0)`으로 연결을 해제해야 합니다.
- 래퍼 내부에서 `buffers`를 `uint32(buffers)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 넘겨야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alDeleteBuffers.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alDeleteBuffers](https://psychtoolbox.org/docs/alDeleteBuffers) · 확인: 2026-12-25 · 관련: [alGenBuffers](alGenBuffers.md), [alBufferData](alBufferData.md), [alIsBuffer](alIsBuffer.md), [alDeleteSources](alDeleteSources.md), [MOAL](MOAL.md)</sub>
